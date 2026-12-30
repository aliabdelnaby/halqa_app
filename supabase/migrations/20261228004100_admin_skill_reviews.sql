-- حلقة: قائمة «مهارات للمراجعة» عند المدير. المهارة المكتوبة بـ«أخرى» تُحفظ
-- وتظهر فوراً بلا مراجعة (قرار المنتج)، لكنها تدخل القائمة حتى يقبلها المدير
-- أو يحذفها، فيلحق ما لا يليق دون فتح كل طالب. والحذف يُشعر الطالب.

-- null = لم يراجعها المدير بعد (المكتوبة بـ«أخرى» فقط؛ مهارات المواد لا تُراجع).
-- القائمة تبدأ بكل المكتوبة الموجودة فيراجعها المدير مرة واحدة.
alter table public.skills add column reviewed_at timestamptz;

-- الطالب لا يعلّم مهارته مقبولة، وتغيير اسمها يعيدها للقائمة حتى لا يُكتب
-- اسم عادي ثم يُبدّل بعد القبول.
create function public.skills_review_guard()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  if public.is_staff() then
    return new;
  end if;
  if tg_op = 'INSERT' or new.custom_title is distinct from old.custom_title then
    new.reviewed_at := null;
  else
    new.reviewed_at := old.reviewed_at;
  end if;
  return new;
end;
$$;

create trigger skills_review_guard
  before insert or update on public.skills
  for each row execute function public.skills_review_guard();

-- ─── إشعار «حذف مهارة» ───
alter table public.notifications
  drop constraint notifications_type_check,
  add constraint notifications_type_check check (type in (
    'fullMatch', 'newRequest', 'sessionReminder', 'requestAccepted',
    'ratingRequired', 'pointsEarned', 'requestRejected', 'skillApproved',
    'reportUpdate', 'sessionCancelled', 'sessionMissed', 'skillRemoved'
  ));

-- ─── القائمة والقبول ───
-- الأحدث أولاً بصاحبها. لغير المدير ترجع فارغة.
create function public.admin_pending_skills()
returns table (
  id uuid,
  kind text,
  title text,
  created_at timestamptz,
  owner_id uuid,
  owner_username text,
  owner_name text
)
language sql stable security definer set search_path = ''
as $$
  select s.id, s.kind, s.custom_title, s.created_at, s.owner_id, p.username,
    p.display_name
  from public.skills s
  join public.profiles p on p.id = s.owner_id
  where public.is_staff() and s.subject_id is null and s.reviewed_at is null
  order by s.created_at desc
  limit 300;
$$;

create function public.admin_approve_skill(p_skill uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  update public.skills set reviewed_at = now()
  where id = p_skill and subject_id is null;
end;
$$;

-- الحذف (من القائمة أو من صفحة الطالب) يُشعر صاحبها باسم المهارة ونوعها.
create or replace function public.admin_delete_skill(p_skill uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  v_skill public.skills;
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  delete from public.skills where id = p_skill and subject_id is null
  returning * into v_skill;
  if v_skill.id is not null then
    perform public.notify(v_skill.owner_id, 'skillRemoved', null,
      case when v_skill.kind = 'teach'
        then jsonb_build_object('my_teach_skill', v_skill.custom_title)
        else jsonb_build_object('my_learn_skill', v_skill.custom_title)
      end);
  end if;
end;
$$;

-- ─── عدّاد ما ينتظر المدير: يضاف إليه المهارات ───
create or replace function public.admin_overview()
returns jsonb
language sql stable security definer set search_path = ''
as $$
  with students as (
    select p.id, p.created_at, p.suspended_at, s.gender
    from public.profiles p
    join public.student_private s on s.id = p.id
    where p.role = 'student' and p.consents_accepted_at is not null
  )
  select case when public.is_staff() then jsonb_build_object(
    'students', (select count(*) from students),
    'male_students', (select count(*) from students where gender = 'male'),
    'female_students',
      (select count(*) from students where gender = 'female'),
    'new_students_week', (select count(*) from students
      where created_at > now() - interval '7 days'),
    'suspended_students',
      (select count(*) from students where suspended_at is not null),
    'pending_requests', (select count(*) from public.exchange_requests
      where status = 'pending' and starts_at > now()),
    'upcoming_sessions', (select count(*) from public.sessions
      where status = 'upcoming' and starts_at > now()),
    'completed_sessions', (select count(*) from public.sessions
      where status = 'completed'),
    'open_reports', (select count(*) from public.student_reports
      where status = 'open'),
    'open_support', (select count(*) from public.support_requests
      where status = 'inReview'),
    'pending_skills', (select count(*) from public.skills
      where subject_id is null and reviewed_at is null)
  ) end;
$$;

revoke execute on function public.skills_review_guard()
  from public, anon, authenticated;
revoke execute on function public.admin_pending_skills() from public, anon;
revoke execute on function public.admin_approve_skill(uuid) from public, anon;
revoke execute on function public.admin_delete_skill(uuid) from public, anon;
revoke execute on function public.admin_overview() from public, anon;

grant execute on function public.admin_pending_skills() to authenticated;
grant execute on function public.admin_approve_skill(uuid) to authenticated;
grant execute on function public.admin_delete_skill(uuid) to authenticated;
grant execute on function public.admin_overview() to authenticated;
