-- تنبيه «أخذ لقطة شاشة» في شات الجلسة: رسالة من نوع screenshot بلا نص ولا
-- مرفق، يكتبها تطبيق من أخذ اللقطة (أندرويد 14 أو أحدث) فتظهر للطرفين سطر
-- نظام. سياسة الإدراج نفسها (عضو، والجلسة غير ملغاة، وقبل 24 ساعة من نهايتها).

alter table public.session_messages
  drop constraint session_messages_kind_check;

alter table public.session_messages
  add constraint session_messages_kind_check
  check (kind in ('text', 'voice', 'image', 'file', 'screenshot'));
