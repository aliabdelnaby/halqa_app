-- إصلاح حذف الحساب: الطلب يبقى عند الطرف الآخر بلا صاحبه (set null)، فإذا
-- حُذف الطرفان صار الاثنان null، و«null is distinct from null» خطأ فيرفض
-- الشرط القديم الحذف. الشرط الآن يمنع إرسال الطالب لنفسه فقط.

alter table public.exchange_requests
  drop constraint if exists exchange_requests_check,
  drop constraint if exists exchange_requests_not_self;

alter table public.exchange_requests
  add constraint exchange_requests_not_self
  check (sender_id is null or receiver_id is null or sender_id <> receiver_id);
