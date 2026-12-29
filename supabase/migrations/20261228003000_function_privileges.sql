-- حلقة: تشديد صلاحيات الدوال (تحذيرات Security Advisor).
-- Postgres يسمح لأي أحد (public) بتشغيل الدالة الجديدة، فكانت دوال
-- security definer كثيرة قابلة للاستدعاء بلا تسجيل دخول، ومنها gender_of
-- التي تكشف جنس طالب لمن يعرف معرّفه.
--
-- القاعدة الآن:
-- - لا شيء لغير المسجّل (anon) إلا username_available، لأن التسجيل
--   يسأل عن الاسم قبل إنشاء الحساب.
-- - دوال المشغّلات (trigger) لا يستدعيها أحد مباشرة: المشغّل يعمل بلا
--   صلاحية تشغيل.
-- - ما كان الطالب المسجّل يشغّله يبقى له صراحةً: دوال التطبيق ودوال
--   سياسات RLS (is_staff وgender_of وis_session_member...) التي تُقيَّم
--   بصلاحياته.

do $$
declare
  f record;
begin
  for f in
    select p.oid::regprocedure as sig,
           p.prorettype = 'trigger'::regtype as is_trigger,
           p.proname
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'public' and p.prokind = 'f'
      -- دوال الإضافات (مثل pg_net قبل نقله) ليست لنا.
      and not exists (
        select 1 from pg_depend d
        where d.objid = p.oid and d.deptype = 'e'
      )
  loop
    if f.proname = 'username_available' then
      continue;
    end if;

    if f.is_trigger then
      execute format(
        'revoke execute on function %s from public, anon, authenticated',
        f.sig);
    else
      if has_function_privilege('authenticated', f.sig, 'execute') then
        execute format(
          'grant execute on function %s to authenticated', f.sig);
      end if;
      execute format(
        'revoke execute on function %s from public, anon', f.sig);
    end if;
  end loop;
end;
$$;

-- الدوال الجديدة في المستقبل لا تُتاح لأحد تلقائياً؛ كل migration يمنح
-- ما يحتاجه صراحةً كما يفعل من قبل.
alter default privileges in schema public
  revoke execute on functions from public, anon;

-- pg_net في مخطط public (تحذير Extension in Public). دواله في مخطط net
-- دائماً، فنقله إلى extensions لا يغيّر net.http_post في مهمة المرفقات.
drop extension if exists pg_net;
create extension if not exists pg_net schema extensions;
