-- حذف مادة من إعدادات المدير.
-- المادة التي أضافها طالب في مهاراته لا تُحذف (subject_in_use) حتى لا تضيع
-- مهارته، وتُوقف بدلاً من ذلك بـ admin_set_subject_active.

create function public.admin_delete_subject(p_id text)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  if exists (select 1 from public.skills where subject_id = p_id) then
    raise exception 'subject_in_use';
  end if;
  delete from public.subjects where id = p_id;
end;
$$;

revoke execute on function public.admin_delete_subject(text) from public, anon;
grant execute on function public.admin_delete_subject(text) to authenticated;
