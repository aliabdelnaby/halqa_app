-- محادثة البلاغ عند المدير على صفحات (50 رسالة، والتطبيق يطلب رسالة زائدة
-- ليعرف إن بقي غيرها)، فلا تُنزَّل مرفقات المحادثة كلها عند فتحها. الترتيب
-- من الأقدم لأن المدير يقرأ المحادثة من أولها. تحتاج page_limit من
-- migration pagination.

drop function public.admin_report_messages(uuid, uuid);
create function public.admin_report_messages(
  p_report uuid,
  p_session uuid,
  p_limit integer default 51,
  p_offset integer default 0
)
returns table (
  id uuid,
  from_reporter boolean,
  kind text,
  body text,
  attachment_path text,
  attachment_name text,
  attachment_size integer,
  duration_ms integer,
  attachment_deleted_at timestamptz,
  created_at timestamptz
)
language sql stable security definer set search_path = ''
as $$
  select m.id, m.sender_id = r.reporter_id, m.kind, m.body,
    m.attachment_path, m.attachment_name, m.attachment_size, m.duration_ms,
    m.attachment_deleted_at, m.created_at
  from public.session_messages m
  join public.sessions s on s.id = m.session_id
  join public.student_reports r on r.id = p_report
  where public.is_staff() and s.id = p_session
    and ((s.sender_id = r.reporter_id and s.receiver_id = r.reported_id)
      or (s.sender_id = r.reported_id and s.receiver_id = r.reporter_id))
  order by m.created_at, m.id
  limit public.page_limit(p_limit) offset greatest(coalesce(p_offset, 0), 0);
$$;

revoke execute on function public.admin_report_messages(uuid, uuid, integer, integer)
  from public, anon;
grant execute on function public.admin_report_messages(uuid, uuid, integer, integer)
  to authenticated;
