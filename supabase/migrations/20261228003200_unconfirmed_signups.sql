-- التسجيل المتروك قبل تأكيد البريد: الحساب والملف يُنشآن مع بداية التسجيل،
-- فمن أغلق التطبيق في صفحة الرمز كان يبقى حاجزاً لاسم المستخدم والبريد.

-- ─── إعادة التسجيل بالبريد نفسه ───
-- تحذف الحساب غير المؤكد بهذا البريد ثم تجيب هل اسم المستخدم متاح.
-- نحذف بدل أن نعيد استخدامه لأن Supabase لا يحدّث كلمة المرور ولا البيانات
-- الإضافية (الاسم والجنس) لحساب موجود غير مؤكد، فتبقى قيم المحاولة الأولى.
-- الحساب المؤكد لا يُمس، وحذف غير المؤكد لا يضر صاحبه: يسجّل من جديد.
create function public.prepare_signup(p_username text, p_email text)
returns boolean
language plpgsql volatile security definer set search_path = ''
as $$
begin
  delete from auth.users
  where lower(email) = lower(trim(p_email))
    and email_confirmed_at is null;

  return not exists (
    select 1 from public.profiles
    where lower(username) = lower(p_username)
  );
end;
$$;

-- يُستدعى قبل الدخول، فيحتاجه غير المسجّل.
revoke execute on function public.prepare_signup(text, text) from public;
grant execute on function public.prepare_signup(text, text) to anon, authenticated;

-- ─── تنظيف تلقائي ───
-- من لم يؤكد بريده خلال 24 ساعة يُحذف حسابه فيتحرر اسمه وبريده لغيره.
create function public.purge_unconfirmed_signups()
returns void
language sql volatile security definer set search_path = ''
as $$
  delete from auth.users
  where email_confirmed_at is null
    and created_at < now() - interval '24 hours';
$$;

-- لـ pg_cron وحده.
revoke execute on function public.purge_unconfirmed_signups() from public, anon, authenticated;

select cron.schedule('halqa-purge-unconfirmed', '30 * * * *',
  'select public.purge_unconfirmed_signups()');
