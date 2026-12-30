-- حلقة: بقية واجهة المدير: طلبات الدعم، والطلاب وتفاصيلهم وتعديل المرحلة،
-- والمواد الدراسية، ومدد الاحتفاظ. كلها للمدير وحده (is_staff) لأن ملفات
-- الطلاب من الجنس الآخر لا تُقرأ بالسياسات العادية.

-- ─── طلبات الدعم ───
-- الأحدث أولاً باسم صاحبها وجنسه (لصياغة نوع «الإبلاغ عن طالب/طالبة»).
create function public.admin_support_requests()
returns table (
  id uuid,
  type text,
  subject text,
  details text,
  status text,
  created_at timestamptz,
  resolved_at timestamptz,
  requester_id uuid,
  requester_username text,
  requester_name text,
  requester_gender text
)
language sql stable security definer set search_path = ''
as $$
  select r.id, r.type, r.subject, r.details, r.status, r.created_at,
    r.resolved_at, r.requester_id, p.username, p.display_name, sp.gender
  from public.support_requests r
  left join public.profiles p on p.id = r.requester_id
  left join public.student_private sp on sp.id = r.requester_id
  where public.is_staff()
  order by r.created_at desc
  limit 300;
$$;

-- «تم الحل»: مشغّل notify_support_resolved يسجّل الوقت ويُشعر صاحب الطلب.
create function public.admin_resolve_support(p_request uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  update public.support_requests set status = 'resolved'
  where id = p_request and status = 'inReview';
end;
$$;

-- ─── الطلاب ───
-- من أكمل التسجيل، الأحدث أولاً. البحث والتصفية في التطبيق.
create function public.admin_students()
returns table (
  id uuid,
  username text,
  display_name text,
  stage text,
  grade smallint,
  gender text,
  suspended boolean,
  exchanges integer,
  open_reports integer
)
language sql stable security definer set search_path = ''
as $$
  select p.id, p.username, p.display_name, p.stage, p.grade, sp.gender,
    p.suspended_at is not null,
    (select count(*)::integer from public.sessions s
      where s.status = 'completed' and p.id in (s.sender_id, s.receiver_id)),
    (select count(*)::integer from public.student_reports r
      where r.reported_id = p.id and r.status = 'open')
  from public.profiles p
  join public.student_private sp on sp.id = p.id
  where public.is_staff()
    and p.role = 'student' and p.consents_accepted_at is not null
  order by p.created_at desc
  limit 1000;
$$;

-- أسماء مهارات الطالب بالترتيب الذي أضافها به (المادة باسمها أو المكتوبة).
create function public.admin_skill_titles(p_user uuid, p_kind text)
returns jsonb
language sql stable security definer set search_path = ''
as $$
  select coalesce(jsonb_agg(coalesce(sub.title, s.custom_title)
    order by s.created_at), '[]')
  from public.skills s
  left join public.subjects sub on sub.id = s.subject_id
  where s.owner_id = p_user and s.kind = p_kind;
$$;

-- بيانات طالب واحد: الأرقام والمهارات (باسم المادة العربي) والبلاغات عليه.
-- null لغير المدير أو لمعرّف غير موجود.
create function public.admin_student(p_student uuid)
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

-- تغيير المرحلة والصف بطلب الطالب عبر الدعم. قيد الجدول يرفض صفاً خارج
-- المرحلة.
create function public.admin_set_grade(
  p_student uuid, p_stage text, p_grade smallint)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  update public.profiles set stage = p_stage, grade = p_grade
  where id = p_student and role = 'student';
end;
$$;

-- ─── المواد الدراسية ───
-- المدير يقرأ كل المواد (والموقوفة) مباشرة من الجدول بسياسة subjects_read.
-- إضافة (p_id = null) أو تعديل. المادة الجديدة تأخذ معرّفاً مولّداً وتصنيفها
-- اسم مجموعتها، وأيقونة المصباح العامة.
create function public.admin_save_subject(
  p_id text, p_title text, p_title_en text, p_group text)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  if p_id is null then
    insert into public.subjects (id, title, title_en, category_title,
      category_title_en, subject_group, icon_key, sort_order)
    values (
      'sub_' || substr(md5(gen_random_uuid()::text), 1, 10),
      trim(p_title), nullif(trim(p_title_en), ''),
      case p_group when 'core' then 'مواد أساسية' else 'مواد اختيارية' end,
      case p_group when 'core' then 'Core subjects' else 'Electives' end,
      p_group, 'custom',
      (select coalesce(max(sort_order), 0) + 10 from public.subjects));
  else
    update public.subjects
    set title = trim(p_title), title_en = nullif(trim(p_title_en), ''),
      subject_group = p_group
    where id = p_id;
  end if;
end;
$$;

-- الإيقاف يخفيها من قائمة الإضافة وتبقى لمن أضافها.
create function public.admin_set_subject_active(p_id text, p_active boolean)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  update public.subjects set is_active = p_active where id = p_id;
end;
$$;

-- ─── مدد الاحتفاظ (بالأيام) ───
-- المفاتيح الثلاثة فقط، ومن يوم إلى عشر سنوات.
create function public.admin_set_retention(p_key text, p_days integer)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  if p_key not in ('chat_retention_days', 'attachment_retention_days',
      'report_retention_days_after_close')
    or p_days not between 1 and 3650 then
    raise exception 'invalid_retention';
  end if;
  update public.app_settings
  set value = to_jsonb(p_days), updated_at = now()
  where key = p_key;
end;
$$;

revoke execute on function public.admin_support_requests() from public, anon;
revoke execute on function public.admin_resolve_support(uuid) from public, anon;
revoke execute on function public.admin_students() from public, anon;
revoke execute on function public.admin_student(uuid) from public, anon;
revoke execute on function public.admin_skill_titles(uuid, text)
  from public, anon, authenticated;
revoke execute on function public.admin_set_grade(uuid, text, smallint)
  from public, anon;
revoke execute on function public.admin_save_subject(text, text, text, text)
  from public, anon;
revoke execute on function public.admin_set_subject_active(text, boolean)
  from public, anon;
revoke execute on function public.admin_set_retention(text, integer)
  from public, anon;

grant execute on function public.admin_support_requests() to authenticated;
grant execute on function public.admin_resolve_support(uuid) to authenticated;
grant execute on function public.admin_students() to authenticated;
grant execute on function public.admin_student(uuid) to authenticated;
grant execute on function public.admin_set_grade(uuid, text, smallint)
  to authenticated;
grant execute on function public.admin_save_subject(text, text, text, text)
  to authenticated;
grant execute on function public.admin_set_subject_active(text, boolean)
  to authenticated;
grant execute on function public.admin_set_retention(text, integer)
  to authenticated;
