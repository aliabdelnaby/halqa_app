-- صلاحيات الجداول للمستخدم المسجّل (authenticated).
-- مشاريع Supabase الجديدة لا تمنح الجداول صلاحيات تلقائياً، فنمنح هنا
-- العمليات التي تسمح بها سياسات RLS فقط، والسياسات تحدد الصفوف.
-- الزائر (anon) بلا صلاحية على أي جدول؛ يستخدم دوال RPC فقط.

grant select, insert, update, delete on public.app_settings to authenticated;

grant select, update on public.profiles to authenticated;
grant select, update on public.student_private to authenticated;
grant select, insert, update, delete on public.availability_slots to authenticated;
grant select, insert, update, delete on public.skills to authenticated;

-- الحالات تتغير عبر الدوال وحدها، فلا update على الطلبات والجلسات.
grant select, insert on public.exchange_requests to authenticated;
grant select on public.sessions to authenticated;
grant select, insert on public.session_messages to authenticated;
grant select on public.session_ratings to authenticated;
grant select, insert, delete on public.blocks to authenticated;

-- update للمدير فقط بحكم السياسات.
grant select, insert, update on public.student_reports to authenticated;
grant select, insert, update on public.support_requests to authenticated;

-- الإشعارات: قراءة، وتعليم المقروء ممنوح في ملف RLS (عمود is_read فقط).
grant select on public.notifications to authenticated;
