-- حلقة: دالتان مساعدتان لا يحتاجهما الطالب مباشرة. gender_of تكشف جنس
-- طالب من معرّفه، وusername_of اسمه. تستدعيهما دوال security definer
-- أخرى (same_gender والإشعارات وفحص الطلب) بصلاحية مالكها، فإغلاقهما على
-- الطالب لا يغيّر شيئاً في التطبيق ولا في سياسات RLS.
-- وrls_auto_enable دالة من Supabase نفسها تعمل كمشغّل أحداث بلا استدعاء.

revoke execute on function public.gender_of(uuid) from authenticated;
revoke execute on function public.username_of(uuid) from authenticated;

do $$
begin
  if to_regprocedure('public.rls_auto_enable()') is not null then
    revoke execute on function public.rls_auto_enable() from authenticated;
  end if;
end;
$$;
