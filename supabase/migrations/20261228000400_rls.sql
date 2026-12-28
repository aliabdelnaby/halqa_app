-- حلقة: صلاحيات الصفوف (RLS). كل جدول مقفول افتراضياً، وما لا سياسة له
-- لا يُكتب إلا من الدوال (security definer). المدير يرى كل شيء عبر is_staff().

alter table public.app_settings enable row level security;
alter table public.profiles enable row level security;
alter table public.student_private enable row level security;
alter table public.availability_slots enable row level security;
alter table public.skills enable row level security;
alter table public.exchange_requests enable row level security;
alter table public.sessions enable row level security;
alter table public.session_messages enable row level security;
alter table public.session_ratings enable row level security;
alter table public.blocks enable row level security;
alter table public.student_reports enable row level security;
alter table public.support_requests enable row level security;
alter table public.notifications enable row level security;

-- ─── الإعدادات: المدير فقط ───
create policy app_settings_staff on public.app_settings
  for all using (public.is_staff()) with check (public.is_staff());

-- ─── الملف العام: نفسي، أو من جنسي غير المحظور، أو المدير ───
create policy profiles_select on public.profiles for select using (
  id = auth.uid() or public.is_staff()
  or (public.same_gender(id) and not public.is_blocked_between(auth.uid(), id))
);
create policy profiles_update on public.profiles for update
  using (id = auth.uid() or public.is_staff())
  with check (id = auth.uid() or public.is_staff());

-- ─── البيانات الداخلية: صاحبها والمدير فقط ───
create policy student_private_select on public.student_private for select
  using (id = auth.uid() or public.is_staff());
create policy student_private_update on public.student_private for update
  using (id = auth.uid() or public.is_staff())
  with check (id = auth.uid() or public.is_staff());

-- ─── الأوقات: صاحبها (وتظهر للزميل عند الطلب لاحقاً عبر دالة) ───
create policy availability_own on public.availability_slots
  for all using (owner_id = auth.uid())
  with check (owner_id = auth.uid());
create policy availability_staff on public.availability_slots
  for select using (public.is_staff());

-- ─── المهارات: تُقرأ كالملف العام، ويعدّلها صاحبها ───
create policy skills_select on public.skills for select using (
  owner_id = auth.uid() or public.is_staff()
  or (public.same_gender(owner_id)
      and not public.is_blocked_between(auth.uid(), owner_id))
);
create policy skills_insert on public.skills for insert
  with check (owner_id = auth.uid());
create policy skills_update on public.skills for update
  using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy skills_delete on public.skills for delete
  using (owner_id = auth.uid());

-- ─── الطلبات: طرفاه والمدير. الإرسال مباشر (والمشغّل يتحقق)، والرد بالدوال ───
create policy requests_select on public.exchange_requests for select using (
  auth.uid() in (sender_id, receiver_id) or public.is_staff()
);
create policy requests_insert on public.exchange_requests for insert
  with check (sender_id = auth.uid());

-- ─── الجلسات: طرفاها والمدير، والتعديل بالدوال فقط ───
create policy sessions_select on public.sessions for select using (
  auth.uid() in (sender_id, receiver_id) or public.is_staff()
);

-- ─── الشات ───
create policy messages_select on public.session_messages for select using (
  public.is_session_member(session_id) or public.is_staff()
);
create policy messages_insert on public.session_messages for insert with check (
  sender_id = auth.uid() and public.can_write_session(session_id)
);

-- ─── التقييم: لا يظهر للطرف الآخر إلا بعد إرسال الطرفين ───
-- العدّ بدالة security definer حتى لا تقرأ السياسة جدولها فتدخل في حلقة.
create function public.ratings_count(p_session uuid)
returns bigint
language sql stable security definer set search_path = ''
as $$
  select count(*) from public.session_ratings where session_id = p_session;
$$;

create policy ratings_select on public.session_ratings for select using (
  rater_id = auth.uid() or public.is_staff()
  or (public.is_session_member(session_id)
      and public.ratings_count(session_id) = 2)
);

-- ─── الحظر: صاحبه فقط ───
create policy blocks_own on public.blocks
  for all using (blocker_id = auth.uid())
  with check (blocker_id = auth.uid());

-- ─── البلاغات وطلبات الدعم: صاحبها يرسل ويقرأ، والمدير يراجع ───
create policy reports_insert on public.student_reports for insert
  with check (reporter_id = auth.uid() and status = 'open');
create policy reports_select on public.student_reports for select
  using (reporter_id = auth.uid() or public.is_staff());
create policy reports_staff_update on public.student_reports for update
  using (public.is_staff()) with check (public.is_staff());

create policy support_insert on public.support_requests for insert
  with check (requester_id = auth.uid() and status = 'inReview');
create policy support_select on public.support_requests for select
  using (requester_id = auth.uid() or public.is_staff());
create policy support_staff_update on public.support_requests for update
  using (public.is_staff()) with check (public.is_staff());

-- ─── الإشعارات: صاحبها يقرأ ويعلّم المقروء فقط ───
create policy notifications_select on public.notifications for select
  using (recipient_id = auth.uid());
create policy notifications_update on public.notifications for update
  using (recipient_id = auth.uid()) with check (recipient_id = auth.uid());
revoke update on public.notifications from authenticated;
grant update (is_read) on public.notifications to authenticated;

-- ─── مرفقات الشات: حاوية خاصة، المسار <session_id>/<اسم الملف> ───
insert into storage.buckets (id, name, public, file_size_limit)
values ('session-attachments', 'session-attachments', false, 10485760);

create policy attachments_select on storage.objects for select using (
  bucket_id = 'session-attachments'
  and public.is_session_member(((storage.foldername(name))[1])::uuid)
);
create policy attachments_insert on storage.objects for insert with check (
  bucket_id = 'session-attachments'
  and public.can_write_session(((storage.foldername(name))[1])::uuid)
);
