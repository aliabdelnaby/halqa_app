-- حلقة: رسائل الشات لحظياً. Realtime يطبّق سياسة messages_select نفسها،
-- فلا تصل الرسالة إلا لطرفي الجلسة.
alter publication supabase_realtime add table public.session_messages;
