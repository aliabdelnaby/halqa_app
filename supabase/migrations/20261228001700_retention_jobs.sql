-- حلقة: جدولة مدد الاحتفاظ (قيمها في app_settings يعدّلها المدير):
-- 1) purge_expired_data يومياً: الرسائل بعد 90 يوماً، والبلاغات المغلقة بعد سنة.
-- 2) Edge Function «purge-attachments» يومياً: ملفات المرفقات بعد 30 يوماً.
--
-- قبل تشغيل هذا الملف، مرة واحدة في SQL Editor (رابط المشروع ليس في الملفات):
--   select vault.create_secret('<رابط المشروع>', 'project_url');

create extension if not exists pg_net;

-- الملف المحذوف تبقى رسالته، ويُعلَّم هنا حتى لا تُعاد محاولة حذفه.
alter table public.session_messages
  add column attachment_deleted_at timestamptz;

create index session_messages_attachments_pending_idx
  on public.session_messages (created_at)
  where attachment_path is not null and attachment_deleted_at is null;

-- الدالة تعمل بمفتاح الخادم (service_role)، والمشاريع الجديدة لا تمنحه
-- الجداول تلقائياً: تقرأ مدة الاحتفاظ والرسائل، وتعلّم المحذوف فقط.
grant select on public.app_settings to service_role;
grant select, update (attachment_deleted_at)
  on public.session_messages to service_role;

-- 3 صباحاً بتوقيت السعودية = 00:00 UTC.
select cron.schedule('halqa-purge', '0 0 * * *',
  'select public.purge_expired_data()');

select cron.schedule('halqa-purge-attachments', '15 0 * * *', $$
  select net.http_post(
    url := (select decrypted_secret from vault.decrypted_secrets
            where name = 'project_url') || '/functions/v1/purge-attachments',
    headers := '{"Content-Type": "application/json"}'::jsonb,
    body := '{}'::jsonb
  );
$$);
