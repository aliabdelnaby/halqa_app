-- «مرات الغياب» في بيانات الطالب عند المدير: الجلسات التي ألغاها زميله بـ
-- «زميلي لم يحضر» (peerNoShow). لا عقوبة تلقائية، فالمدير يقرر الإيقاف.
-- create or replace: التوقيع والنوع كما هما، والباقي كما في admin_students_settings.

create or replace function public.admin_student(p_student uuid)
returns jsonb
language sql stable security definer set search_path = ''
as $$
  select jsonb_build_object(
    'id', p.id,
    'username', p.username,
    'display_name', p.display_name,
    'stage', p.stage,
    'grade', p.grade,
    'gender', sp.gender,
    'created_at', p.created_at,
    'suspended', p.suspended_at is not null,
    'sessions', (select count(*) from public.sessions s
      where s.status <> 'cancelled' and p.id in (s.sender_id, s.receiver_id)),
    'exchanges', (select count(*) from public.sessions s
      where s.status = 'completed' and p.id in (s.sender_id, s.receiver_id)),
    'no_shows', (select count(*) from public.sessions s
      where s.status = 'cancelled' and s.cancel_reason = 'peerNoShow'
        and p.id in (s.sender_id, s.receiver_id)
        and s.cancelled_by is distinct from p.id),
    'rating', (select round(avg(r.stars), 1) from public.session_ratings r
      join public.sessions s on s.id = r.session_id
      where s.status = 'completed' and p.id in (s.sender_id, s.receiver_id)
        and r.rater_id <> p.id),
    'teach', public.admin_skill_titles(p.id, 'teach'),
    'learn', public.admin_skill_titles(p.id, 'learn'),
    'reports', (select coalesce(jsonb_agg(jsonb_build_object(
        'id', r.id, 'reason', r.reason, 'note', r.note, 'status', r.status,
        'created_at', r.created_at) order by r.created_at desc), '[]')
      from (select * from public.student_reports
        where reported_id = p.id order by created_at desc limit 20) r)
  )
  from public.profiles p
  join public.student_private sp on sp.id = p.id
  where public.is_staff() and p.id = p_student and p.role = 'student';
$$;

revoke execute on function public.admin_student(uuid) from public, anon;
grant execute on function public.admin_student(uuid) to authenticated;
