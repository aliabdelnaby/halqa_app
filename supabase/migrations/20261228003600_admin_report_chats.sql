-- حلقة: «عرض المحادثة» في بلاغات المدير. المدير يرى شات جلسات صاحب البلاغ
-- والمُبلَّغ عنه مع بعضهما فقط، أياً كان مكان البلاغ (الشات أو الملف العام أو
-- التطابق)، لأن سياسة الخصوصية تقصر اطلاعه على ما يلزم لمراجعة البلاغ.

-- ─── عدد المحادثات في قائمة البلاغات ───
-- الجلسات بين الطرفين التي فيها رسالة واحدة على الأقل؛ صفر يُخفي الزر.
create function public.report_chat_sessions(p_a uuid, p_b uuid)
returns integer
language sql stable security definer set search_path = ''
as $$
  select count(*)::integer from public.sessions s
  where p_a is not null and p_b is not null
    and ((s.sender_id = p_a and s.receiver_id = p_b)
      or (s.sender_id = p_b and s.receiver_id = p_a))
    and exists (select 1 from public.session_messages m
      where m.session_id = s.id);
$$;

-- تغيّر شكل الجدول المرجَع يحتاج حذف الدالة وإعادتها.
drop function public.admin_reports();
create function public.admin_reports()
returns table (
  id uuid,
  reason text,
  note text,
  status text,
  created_at timestamptz,
  closed_at timestamptz,
  reporter_username text,
  reported_id uuid,
  reported_username text,
  reported_name text,
  reported_suspended boolean,
  reported_open_reports integer,
  chat_sessions integer
)
language sql stable security definer set search_path = ''
as $$
  select r.id, r.reason, r.note, r.status, r.created_at, r.closed_at,
    reporter.username, r.reported_id, reported.username, reported.display_name,
    reported.suspended_at is not null,
    (select count(*)::integer from public.student_reports o
      where o.reported_id = r.reported_id and o.status = 'open'),
    public.report_chat_sessions(r.reporter_id, r.reported_id)
  from public.student_reports r
  left join public.profiles reporter on reporter.id = r.reporter_id
  left join public.profiles reported on reported.id = r.reported_id
  where public.is_staff()
  order by r.created_at desc
  limit 300;
$$;

-- ─── جلسات البلاغ ───
-- الطرفان والجلسات التي فيها رسائل، الأحدث أولاً. null لغير المدير.
create function public.admin_report_chats(p_report uuid)
returns jsonb
language sql stable security definer set search_path = ''
as $$
  select jsonb_build_object(
    'reporter_id', r.reporter_id,
    'reporter_username', reporter.username,
    'reported_id', r.reported_id,
    'reported_username', reported.username,
    'sessions', (select coalesce(jsonb_agg(jsonb_build_object(
        'id', s.id, 'starts_at', s.starts_at, 'status', s.status,
        'first_skill', s.first_skill, 'second_skill', s.second_skill)
        order by s.starts_at desc), '[]')
      from public.sessions s
      where ((s.sender_id = r.reporter_id and s.receiver_id = r.reported_id)
          or (s.sender_id = r.reported_id and s.receiver_id = r.reporter_id))
        and exists (select 1 from public.session_messages m
          where m.session_id = s.id))
  )
  from public.student_reports r
  left join public.profiles reporter on reporter.id = r.reporter_id
  left join public.profiles reported on reported.id = r.reported_id
  where public.is_staff() and r.id = p_report;
$$;

-- رسائل جلسة واحدة من جلسات البلاغ، الأقدم أولاً، وfrom_reporter لرسائل
-- صاحب البلاغ. جلسة ليست بين طرفي البلاغ لا ترجع شيئاً.
create function public.admin_report_messages(p_report uuid, p_session uuid)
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
  order by m.created_at;
$$;

-- ─── المرفقات ───
-- المدير ينزّل مرفقات الرسائل التي تعرضها الدالة السابقة.
drop policy attachments_select on storage.objects;
create policy attachments_select on storage.objects for select using (
  bucket_id = 'session-attachments'
  and (public.is_session_member(((storage.foldername(name))[1])::uuid)
    or public.is_staff())
);

revoke execute on function public.report_chat_sessions(uuid, uuid)
  from public, anon, authenticated;
revoke execute on function public.admin_reports() from public, anon;
revoke execute on function public.admin_report_chats(uuid) from public, anon;
revoke execute on function public.admin_report_messages(uuid, uuid)
  from public, anon;

grant execute on function public.admin_reports() to authenticated;
grant execute on function public.admin_report_chats(uuid) to authenticated;
grant execute on function public.admin_report_messages(uuid, uuid)
  to authenticated;
