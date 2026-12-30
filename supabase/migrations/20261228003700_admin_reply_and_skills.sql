-- حلقة: رد المدير المكتوب على طلب الدعم (اختياري، يراه الطالب في «بلاغاتي»)،
-- وحذف المدير لمهارة مكتوبة بـ«أخرى» لا تليق، لأن المهارات تُحفظ بلا مراجعة.

-- ─── رد المدير ───
alter table public.support_requests
  add column admin_reply text check (char_length(admin_reply) <= 300);

-- الطالب يدرج طلبه بنفسه، فلا يكتب رداً باسم المدير.
create function public.support_reply_guard()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    new.admin_reply := null;
  end if;
  return new;
end;
$$;

create trigger support_requests_reply_guard
  before insert on public.support_requests
  for each row execute function public.support_reply_guard();

-- «تم الحل» مع رد اختياري. مشغّل notify_support_resolved يسجّل الوقت ويُشعر
-- صاحب الطلب كما كان.
drop function public.admin_resolve_support(uuid);
create function public.admin_resolve_support(p_request uuid, p_reply text)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  update public.support_requests
  set status = 'resolved', admin_reply = nullif(trim(p_reply), '')
  where id = p_request and status = 'inReview';
end;
$$;

-- تغيّر شكل الجدول المرجَع يحتاج حذف الدالة وإعادتها.
drop function public.admin_support_requests();
create function public.admin_support_requests()
returns table (
  id uuid,
  type text,
  subject text,
  details text,
  status text,
  created_at timestamptz,
  resolved_at timestamptz,
  admin_reply text,
  requester_id uuid,
  requester_username text,
  requester_name text,
  requester_gender text
)
language sql stable security definer set search_path = ''
as $$
  select r.id, r.type, r.subject, r.details, r.status, r.created_at,
    r.resolved_at, r.admin_reply, r.requester_id, p.username, p.display_name,
    sp.gender
  from public.support_requests r
  left join public.profiles p on p.id = r.requester_id
  left join public.student_private sp on sp.id = r.requester_id
  where public.is_staff()
  order by r.created_at desc
  limit 300;
$$;

-- ─── مهارات الطالب في صفحته عند المدير ───
-- كل مهارة بمعرّفها واسمها، و custom للمكتوبة بـ«أخرى» (وحدها تُحذف).
create or replace function public.admin_skill_titles(p_user uuid, p_kind text)
returns jsonb
language sql stable security definer set search_path = ''
as $$
  select coalesce(jsonb_agg(jsonb_build_object(
      'id', s.id,
      'title', coalesce(sub.title, s.custom_title),
      'custom', s.subject_id is null)
    order by s.created_at), '[]')
  from public.skills s
  left join public.subjects sub on sub.id = s.subject_id
  where s.owner_id = p_user and s.kind = p_kind;
$$;

create function public.admin_delete_skill(p_skill uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  delete from public.skills where id = p_skill and subject_id is null;
end;
$$;

revoke execute on function public.support_reply_guard()
  from public, anon, authenticated;
revoke execute on function public.admin_resolve_support(uuid, text)
  from public, anon;
revoke execute on function public.admin_support_requests() from public, anon;
revoke execute on function public.admin_skill_titles(uuid, text)
  from public, anon, authenticated;
revoke execute on function public.admin_delete_skill(uuid) from public, anon;

grant execute on function public.admin_resolve_support(uuid, text)
  to authenticated;
grant execute on function public.admin_support_requests() to authenticated;
grant execute on function public.admin_delete_skill(uuid) to authenticated;
