-- حلقة: نقطة الجرس تتابع الإشعارات لحظياً (وصول إشعار أو قراءته).
-- Realtime يحترم سياسة القراءة، فلا يصل للطالب إلا إشعاراته.
alter publication supabase_realtime add table public.notifications;
