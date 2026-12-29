-- حلقة: إيقاف الحساب المخالف.
-- المدير يكتب وقتاً في profiles.suspended_at من لوحة Supabase (Table Editor)
-- فيوقف الحساب، ويمسحه (null) فيعيده. الحساب الموقوف:
--   - يخرج من التطبيق عند فتحه أو دخوله برسالة (sessionStatus في التطبيق).
--   - لا يظهر في التطابقات ولا ملفه العام، ولا يرسل طلباً ولا يُرسَل إليه.
--   - تُلغى عند إيقافه طلباته المنتظرة وجلساته القادمة، ويُشعَر زملاؤها.

alter table public.profiles add column suspended_at timestamptz;

-- ─── الطالب لا يغيّر حالة إيقافه (المدير من اللوحة حيث auth.uid() فارغ) ───
create or replace function public.protect_profile_columns()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  -- auth.uid() فارغ في لوحة Supabase ودوال الخادم: تعيين المدير يتم من هناك.
  if auth.uid() is null or public.is_staff() then
    new.updated_at := now();
    return new;
  end if;
  if new.role is distinct from old.role then
    raise exception 'role_change_not_allowed';
  end if;
  if new.suspended_at is distinct from old.suspended_at then
    raise exception 'suspension_change_not_allowed';
  end if;
  -- المرحلة والصف تُحدَّدان مرة في التسجيل، وتغييرهما عبر فريق الدعم.
  if old.stage is not null and (
    new.stage is distinct from old.stage
    or new.grade is distinct from old.grade
  ) then
    raise exception 'stage_change_not_allowed';
  end if;
  if old.consents_accepted_at is not null
    and new.consents_accepted_at is distinct from old.consents_accepted_at then
    raise exception 'consents_change_not_allowed';
  end if;
  new.updated_at := now();
  return new;
end;
$$;

-- ─── عند الإيقاف: إلغاء المنتظر والقادم، وإعلام زملاء الجلسات ───
create function public.cancel_on_suspend()
returns trigger
language plpgsql security definer set search_path = ''
as $$
declare
  s public.sessions;
begin
  update public.exchange_requests set status = 'cancelled'
  where status = 'pending' and new.id in (sender_id, receiver_id);

  for s in
    update public.sessions
    set status = 'cancelled', cancelled_by = new.id, cancelled_at = now(),
        cancel_reason = 'other', cancel_note = null
    where status = 'upcoming' and starts_at > now()
      and new.id in (sender_id, receiver_id)
    returning *
  loop
    perform public.notify(
      case when s.sender_id = new.id then s.receiver_id else s.sender_id end,
      'sessionCancelled', s.id::text,
      jsonb_build_object('peer_username', new.username,
        'session_at', s.starts_at));
  end loop;
  return null;
end;
$$;

revoke execute on function public.cancel_on_suspend()
  from public, anon, authenticated;

create trigger profiles_cancel_on_suspend
  after update of suspended_at on public.profiles
  for each row
  when (old.suspended_at is null and new.suspended_at is not null)
  execute function public.cancel_on_suspend();

-- ─── الموقوف خارج التطابقات والملف العام والطلبات ───
create or replace function public.match_candidates_for(
  p_me uuid, p_student uuid default null
)
returns jsonb
language sql stable security definer set search_path = ''
as $$
  with me as (
    select p.id, p.stage, p.grade, sp.gender, sp.birth_date
    from public.profiles p join public.student_private sp on sp.id = p.id
    where p.id = p_me
  ),
  my_learn as (
    select public.skill_key(subject_id, custom_title) as k
    from public.skills where owner_id = p_me and kind = 'learn'
  ),
  my_teach as (
    select public.skill_key(subject_id, custom_title) as k,
      subject_id, custom_title, level, created_at
    from public.skills where owner_id = p_me and kind = 'teach'
  ),
  cands as (
    select p.id, p.display_name, p.username, p.stage, p.grade
    from me, public.profiles p
    join public.student_private sp on sp.id = p.id
    where p.id <> me.id
      and (p_student is null or p.id = p_student)
      and p.show_in_matching and p.consents_accepted_at is not null
      and p.suspended_at is null
      and p.stage = me.stage and sp.gender = me.gender
      and sp.birth_date between me.birth_date - interval '24 months'
                            and me.birth_date + interval '24 months'
      and not public.is_blocked_between(me.id, p.id)
  ),
  scored as (
    select c.*,
      -- أفضل مهارة يعلّمني إياها (الأعلى مستوى).
      (select jsonb_build_object('subject_id', s.subject_id,
          'custom_title', s.custom_title, 'level', s.level)
        from public.skills s
        where s.owner_id = c.id and s.kind = 'teach'
          and public.skill_key(s.subject_id, s.custom_title)
            in (select k from my_learn)
        order by array_position(
          array['advanced', 'intermediate', 'beginner'], s.level), s.created_at
        limit 1) as learn_from,
      (select count(*) from public.skills s
        where s.owner_id = c.id and s.kind = 'teach'
          and public.skill_key(s.subject_id, s.custom_title)
            in (select k from my_learn)) as hits,
      -- مهارة أعلّمها له (للمتبادل).
      (select jsonb_build_object('subject_id', t.subject_id,
          'custom_title', t.custom_title, 'level', t.level)
        from my_teach t
        where t.k in (select public.skill_key(s.subject_id, s.custom_title)
          from public.skills s where s.owner_id = c.id and s.kind = 'learn')
        order by t.created_at limit 1) as you_teach
    from cands c
  ),
  result as (
    select s.*, st.exchanges, st.rating,
      abs(s.grade - (select grade from me)) as grade_gap,
      round(50.0 * s.hits / greatest((select count(*) from my_learn), 1))::int
        as skills_score,
      case when s.you_teach is null then 0 else 30 end as mutual_score,
      case s.learn_from ->> 'level'
        when 'advanced' then 20 when 'intermediate' then 14 else 8
      end as level_score
    from scored s, public.student_stats(s.id) st
    where s.learn_from is not null
  )
  select coalesce(jsonb_agg(jsonb_build_object(
      'id', r.id, 'display_name', r.display_name, 'username', r.username,
      'stage', r.stage, 'grade', r.grade,
      -- جنس المقترح هو جنسي دائماً، فلا يكشف شيئاً.
      'gender', (select gender from me),
      'teaches', public.skills_json(r.id, 'teach'),
      'learns', public.skills_json(r.id, 'learn'),
      'learn_from', r.learn_from, 'you_teach', r.you_teach,
      'skills_score', r.skills_score, 'mutual_score', r.mutual_score,
      'level_score', r.level_score,
      'rating', r.rating, 'completed_exchanges', r.exchanges)
    order by r.skills_score + r.mutual_score + r.level_score desc,
      r.grade_gap), '[]')
  from result r;
$$;

create or replace function public.student_public_profile(p_student uuid)
returns jsonb
language sql stable security definer set search_path = ''
as $$
  select jsonb_build_object(
    'id', p.id, 'display_name', p.display_name, 'username', p.username,
    'stage', p.stage, 'grade', p.grade, 'bio', coalesce(p.bio, ''),
    'teaches', public.skills_json(p.id, 'teach'),
    'learns', public.skills_json(p.id, 'learn'),
    'completed_sessions', st.exchanges, 'points', st.points)
  from public.profiles p, public.student_stats(p.id) st
  where p.id = p_student and p.id <> auth.uid()
    and p.suspended_at is null
    and public.same_gender(p.id)
    and not public.is_blocked_between(auth.uid(), p.id);
$$;

create or replace function public.validate_new_request()
returns trigger
language plpgsql security definer set search_path = ''
as $$
declare
  v_me public.profiles;
  v_peer public.profiles;
  v_goal text;
begin
  new.sender_id := auth.uid();
  new.status := 'pending';
  new.rejection_reason := null;
  new.rejection_note := null;
  new.responded_at := null;
  select * into v_me from public.profiles where id = new.sender_id;
  select * into v_peer from public.profiles where id = new.receiver_id;
  if v_me.id is null or v_peer.id is null then
    raise exception 'peer_not_found';
  end if;
  -- فصل الجنسين، ولا مطابقة بين مراحل، ولا طلب بين محظورين أو موقوفين.
  if public.gender_of(v_me.id) is distinct from public.gender_of(v_peer.id)
    or v_me.stage is distinct from v_peer.stage
    or public.is_blocked_between(v_me.id, v_peer.id)
    or v_me.suspended_at is not null or v_peer.suspended_at is not null then
    raise exception 'peer_not_allowed';
  end if;
  -- موعد مستقبلي خلال 30 يوماً (maxDaysAhead في الواجهة).
  if new.starts_at <= now() or new.starts_at > now() + interval '31 days' then
    raise exception 'invalid_schedule';
  end if;
  foreach v_goal in array new.goals loop
    if char_length(trim(v_goal)) not between 1 and 80 then
      raise exception 'invalid_goals';
    end if;
  end loop;
  -- طلب واحد منتظر بين الطرفين في أي اتجاه: ينتظر الرد أو يُلغى أولاً.
  if exists (
    select 1 from public.exchange_requests r
    where r.status = 'pending' and r.starts_at > now()
      and ((r.sender_id = v_me.id and r.receiver_id = v_peer.id)
        or (r.sender_id = v_peer.id and r.receiver_id = v_me.id))) then
    raise exception 'duplicate_request';
  end if;
  if public.has_session_conflict(v_me.id, new.starts_at,
      new.duration_minutes) then
    raise exception 'schedule_conflict';
  end if;
  return new;
end;
$$;
