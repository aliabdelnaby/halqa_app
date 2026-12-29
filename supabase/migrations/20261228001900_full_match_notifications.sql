-- حلقة: إشعار «تطابق كامل جديد».
-- التطابق الكامل = المتبادل: كل طالب يعلّم مهارة يريد الآخر تعلمها.
-- يُحسب حين يضيف الطالب مهارة أو يعدّلها، ويصل للطرفين مرة واحدة لكل زوج،
-- كلٌّ بنسبته من جهته، ويحترم «إشعارات التطابق» عبر notify().

-- match_candidates نفسها لطالب [p_me] بدل الطالب الحالي، ليحسب المشغّل
-- النسبة من جهة الزميل أيضاً. داخلية فقط.
create function public.match_candidates_for(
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

revoke execute on function public.match_candidates_for(uuid, uuid)
  from public, anon, authenticated;

-- الواجهة كما هي، والحساب في الدالة الداخلية.
create or replace function public.match_candidates(p_student uuid default null)
returns jsonb
language sql stable security definer set search_path = ''
as $$ select public.match_candidates_for(auth.uid(), p_student); $$;

create function public.notify_full_matches()
returns trigger
language plpgsql security definer set search_path = ''
as $$
declare
  c jsonb;
  peer uuid;
  back jsonb;
begin
  for c in
    select value from jsonb_array_elements(
      public.match_candidates_for(new.owner_id))
    where (value ->> 'mutual_score')::int > 0
  loop
    peer := (c ->> 'id')::uuid;
    -- مرة واحدة لكل زوج، أياً كان من بدأ.
    continue when exists (
      select 1 from public.notifications n
      where n.type = 'fullMatch'
        and ((n.recipient_id = new.owner_id and n.target_id = peer::text)
          or (n.recipient_id = peer and n.target_id = new.owner_id::text)));

    perform public.notify(new.owner_id, 'fullMatch', peer::text,
      jsonb_build_object('peer_username', c ->> 'username',
        'match_score', (c ->> 'skills_score')::int
          + (c ->> 'mutual_score')::int + (c ->> 'level_score')::int));

    -- الزميل يرى الطالب بقواعده هو (قد يكون الطالب مخفياً من التطابقات).
    back := public.match_candidates_for(peer, new.owner_id) -> 0;
    if back is not null then
      perform public.notify(peer, 'fullMatch', new.owner_id::text,
        jsonb_build_object('peer_username', back ->> 'username',
          'match_score', (back ->> 'skills_score')::int
            + (back ->> 'mutual_score')::int + (back ->> 'level_score')::int));
    end if;
  end loop;
  return null;
end;
$$;

revoke execute on function public.notify_full_matches()
  from public, anon, authenticated;

create trigger skills_full_match
  after insert or update of kind, subject_id, custom_title, level
  on public.skills
  for each row execute function public.notify_full_matches();
