-- حلقة: إشعار إلغاء الجلسة للطرف الآخر، ومنع تكرار الطلبات وتعارض المواعيد.

alter table public.notifications
  drop constraint notifications_type_check,
  add constraint notifications_type_check check (type in (
    'fullMatch', 'newRequest', 'sessionReminder', 'requestAccepted',
    'ratingRequired', 'pointsEarned', 'requestRejected', 'skillApproved',
    'reportUpdate', 'sessionCancelled'
  ));

-- جلسة قادمة للطالب يتداخل وقتها مع [p_at] لمدة [p_minutes].
create function public.has_session_conflict(
  p_user uuid, p_at timestamptz, p_minutes int
) returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.sessions s
    where p_user in (s.sender_id, s.receiver_id)
      and s.status = 'upcoming'
      and s.starts_at < p_at + make_interval(mins => p_minutes)
      and p_at < s.starts_at + make_interval(mins => s.duration_minutes));
$$;

revoke execute on function public.has_session_conflict(uuid, timestamptz, int)
  from public, anon, authenticated;

-- ─── إرسال الطلب: الشروط السابقة، وبلا طلب منتظر آخر بين الطرفين، وبلا
-- تعارض مع جلسات المرسل. جلسات المستلم لا تُفحص هنا حتى لا يُكشف جدوله،
-- وتُفحص عند قبوله. ───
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
  -- فصل الجنسين، ولا مطابقة بين مراحل، ولا طلب بين محظورين.
  if public.gender_of(v_me.id) is distinct from public.gender_of(v_peer.id)
    or v_me.stage is distinct from v_peer.stage
    or public.is_blocked_between(v_me.id, v_peer.id) then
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

-- ─── القبول يُرفض إن تعارض الموعد مع جلسة قادمة لأحد الطرفين ───
create or replace function public.respond_to_request(
  p_request uuid, p_accept boolean,
  p_reason text default null, p_note text default null
) returns uuid
language plpgsql security definer set search_path = ''
as $$
declare
  r public.exchange_requests;
  v_session uuid;
  v_note text := nullif(trim(p_note), '');
begin
  select * into r from public.exchange_requests
  where id = p_request for update;
  if r.id is null or r.receiver_id is distinct from auth.uid() then
    raise exception 'request_not_found';
  end if;
  if r.status <> 'pending' then raise exception 'request_not_pending'; end if;
  if r.starts_at <= now() then raise exception 'request_expired'; end if;

  if p_accept then
    if public.has_session_conflict(r.receiver_id, r.starts_at,
        r.duration_minutes)
      or public.has_session_conflict(r.sender_id, r.starts_at,
        r.duration_minutes) then
      raise exception 'schedule_conflict';
    end if;
    update public.exchange_requests
    set status = 'accepted', responded_at = now() where id = r.id;
    insert into public.sessions (request_id, sender_id, receiver_id,
      first_skill, second_skill, starts_at, duration_minutes, goals)
    values (r.id, r.sender_id, r.receiver_id, r.teach_skill, r.learn_skill,
      r.starts_at, r.duration_minutes, r.goals)
    returning id into v_session;
    perform public.notify(r.sender_id, 'requestAccepted', v_session::text,
      jsonb_build_object('peer_username', public.username_of(r.receiver_id),
        'my_teach_skill', r.teach_skill, 'my_learn_skill', r.learn_skill,
        'session_at', r.starts_at));
    return v_session;
  end if;

  if p_reason is null or (p_reason = 'other' and v_note is null) then
    raise exception 'reason_required';
  end if;
  update public.exchange_requests
  set status = 'rejected', responded_at = now(), rejection_reason = p_reason,
      rejection_note = case when p_reason = 'other' then v_note end
  where id = r.id;
  perform public.notify(r.sender_id, 'requestRejected', r.id::text,
    jsonb_build_object('peer_username', public.username_of(r.receiver_id),
      'my_teach_skill', r.teach_skill, 'my_learn_skill', r.learn_skill));
  return null;
end;
$$;

-- ─── إلغاء الجلسة يُعلم الطرف الآخر («sessionCancelled»، يصل دائماً) ───
-- إلغاء الحظر (cancel_on_block) لا يمر من هنا، فلا يعرف المحظور.
create or replace function public.cancel_session(
  p_session uuid, p_reason text, p_note text default null
) returns void
language plpgsql security definer set search_path = ''
as $$
declare
  v_note text := nullif(trim(p_note), '');
  s public.sessions;
  v_peer uuid;
begin
  if p_reason is null or (p_reason = 'other' and v_note is null) then
    raise exception 'reason_required';
  end if;
  update public.sessions
  set status = 'cancelled', cancelled_by = auth.uid(), cancelled_at = now(),
      cancel_reason = p_reason,
      cancel_note = case when p_reason = 'other' then v_note end
  where id = p_session and auth.uid() in (sender_id, receiver_id)
    and status = 'upcoming' and starts_at > now()
  returning * into s;
  if s.id is null then raise exception 'session_not_cancellable'; end if;

  v_peer := case when s.sender_id = auth.uid()
    then s.receiver_id else s.sender_id end;
  perform public.notify(v_peer, 'sessionCancelled', s.id::text,
    jsonb_build_object('peer_username', public.username_of(auth.uid()),
      'session_at', s.starts_at));
end;
$$;
