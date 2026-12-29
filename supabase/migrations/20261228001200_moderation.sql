-- قائمة «الطلاب المحظورون» بشكل BlockedStudentModel.fromMap، الأحدث أولاً.
-- security definer لأن سياسة profiles تخفي المحظور عمن حظره، والدالة لا تعيد
-- إلا اسم من حظرهم الطالب نفسه ليلغي حظرهم.

create function public.my_blocked_students()
returns jsonb
language sql stable security definer set search_path = ''
as $$
  select coalesce(jsonb_agg(jsonb_build_object(
    'id', p.id,
    'username', p.username,
    'display_name', coalesce(p.display_name, p.username)
  ) order by b.created_at desc), '[]'::jsonb)
  from public.blocks b
  join public.profiles p on p.id = b.blocked_id
  where b.blocker_id = auth.uid();
$$;

revoke execute on function public.my_blocked_students() from public, anon;
grant execute on function public.my_blocked_students() to authenticated;
