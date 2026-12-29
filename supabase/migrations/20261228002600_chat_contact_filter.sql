-- منع مشاركة وسائل التواصل في الشات (الجلسات داخل المنصة فقط): الروابط،
-- والبريد، وأرقام الجوال (9 أرقام فأكثر بعد حذف الفواصل، وبالأرقام العربية
-- أيضاً). القاعدة نفسها في ChatContactFilter بالتطبيق للتنبيه الفوري.

create function public.has_contact_info(p_text text)
returns boolean
language sql immutable set search_path = ''
as $$
  select coalesce(
    p_text ~* '(https?://|www\.|\y[a-z0-9-]+\.(com|net|org|me|io|sa|app|ly|gg|co|info|link)\y)'
    or p_text ~* '[^[:space:]@]+@[^[:space:]@]+\.[a-z]{2,}'
    or regexp_replace(
      translate(p_text, '٠١٢٣٤٥٦٧٨٩۰۱۲۳۴۵۶۷۸۹', '01234567890123456789'),
      '[[:space:]().+-]', '', 'g'
    ) ~ '[0-9]{9,}',
    false);
$$;

create function public.block_contact_info()
returns trigger
language plpgsql set search_path = ''
as $$
begin
  if new.kind = 'text' and public.has_contact_info(new.body) then
    raise exception 'contact_not_allowed';
  end if;
  return new;
end;
$$;

create trigger session_messages_block_contact
  before insert or update of body on public.session_messages
  for each row execute function public.block_contact_info();
