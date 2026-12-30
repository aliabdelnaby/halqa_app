-- حلقة: نبذة الطالب في «بيانات الطالب» عند المدير مع «مسح النبذة» التي لا
-- تليق (ويصله إشعار «حذف النبذة»)، وسجل الإعلانات المرسلة.
-- يحتاج admin_announcements (42) قبله.

alter table public.notifications
  drop constraint notifications_type_check,
  add constraint notifications_type_check check (type in (
    'fullMatch', 'newRequest', 'sessionReminder', 'requestAccepted',
    'ratingRequired', 'pointsEarned', 'requestRejected', 'skillApproved',
    'reportUpdate', 'sessionCancelled', 'sessionMissed', 'skillRemoved',
    'announcement', 'bioRemoved'
  ));

-- create or replace: التوقيع والنوع كما هما، والجديد 'bio' فقط.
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
    'bio', p.bio,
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

-- يمسح نبذة لا تليق ويُشعر صاحبها، فيكتب غيرها من تعديل الملف.
create function public.admin_clear_bio(p_student uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  update public.profiles set bio = null
  where id = p_student and role = 'student' and coalesce(bio, '') <> '';
  if found then
    perform public.notify(p_student, 'bioRemoved', null, '{}'::jsonb);
  end if;
end;
$$;

-- سجل الإعلانات: يُقرأ ويُكتب عبر دوال المدير فقط (لا grant ولا سياسات).
create table public.announcements (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  body text not null,
  gender text,
  stage text,
  recipients integer not null default 0,
  sent_by uuid references public.profiles (id) on delete set null,
  created_at timestamptz not null default now()
);
alter table public.announcements enable row level security;

-- create or replace: كما في admin_announcements، ويُسجَّل الإعلان بعد إرساله.
create or replace function public.admin_send_announcement(
  p_title text, p_body text, p_gender text, p_stage text
) returns integer
language plpgsql security definer set search_path = ''
as $$
declare
  v_title text := trim(p_title);
  v_body text := trim(p_body);
  v_count integer;
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  if char_length(v_title) not between 1 and 60
    or char_length(v_body) not between 1 and 300 then
    raise exception 'invalid_announcement';
  end if;
  insert into public.notifications (recipient_id, type, payload)
  select r, 'announcement', jsonb_build_object('title', v_title, 'body', v_body)
  from public.announcement_recipients(p_gender, p_stage) r;
  get diagnostics v_count = row_count;
  insert into public.announcements
    (title, body, gender, stage, recipients, sent_by)
  values (v_title, v_body, p_gender, p_stage, v_count, auth.uid());
  return v_count;
end;
$$;

-- آخر 50 إعلاناً، الأحدث أولاً.
create function public.admin_announcement_log()
returns table (
  id uuid, title text, body text, gender text, stage text,
  recipients integer, created_at timestamptz
)
language sql stable security definer set search_path = ''
as $$
  select a.id, a.title, a.body, a.gender, a.stage, a.recipients, a.created_at
  from public.announcements a
  where public.is_staff()
  order by a.created_at desc
  limit 50;
$$;

revoke execute on function public.admin_student(uuid) from public, anon;
revoke execute on function public.admin_clear_bio(uuid) from public, anon;
revoke execute on function public.admin_send_announcement(text, text, text, text)
  from public, anon;
revoke execute on function public.admin_announcement_log() from public, anon;

grant execute on function public.admin_student(uuid) to authenticated;
grant execute on function public.admin_clear_bio(uuid) to authenticated;
grant execute on function public.admin_send_announcement(text, text, text, text)
  to authenticated;
grant execute on function public.admin_announcement_log() to authenticated;
