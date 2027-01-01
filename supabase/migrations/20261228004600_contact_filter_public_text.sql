-- منع وسائل التواصل (أرقام الجوال والروابط والبريد) في كل نص يراه الزملاء،
-- لا في الشات وحده: الاسم واسم المستخدم والنبذة في الملف العام، واسم المهارة
-- المكتوبة بـ«أخرى» ودروسها، ورسالة طلب التبادل وأهدافه. القاعدة نفسها
-- has_contact_info في chat_contact_filter، والتطبيق ينبّه تحت الحقل قبل الحفظ.
-- بلا استثناء لـ auth.uid() الفارغ لأن ملف التسجيل يُنشأ بمشغّل بلا جلسة.
-- المشغّلات على الإدراج وعلى تعديل هذه الأعمدة فقط، فلا تمس البيانات القديمة.

create function public.block_contact_in_profile()
returns trigger
language plpgsql set search_path = ''
as $$
begin
  if public.has_contact_info(new.username)
    or public.has_contact_info(new.display_name)
    or public.has_contact_info(new.bio) then
    raise exception 'contact_not_allowed';
  end if;
  return new;
end;
$$;

create trigger profiles_block_contact
  before insert or update of username, display_name, bio on public.profiles
  for each row execute function public.block_contact_in_profile();

create function public.block_contact_in_skill()
returns trigger
language plpgsql set search_path = ''
as $$
begin
  if public.has_contact_info(new.custom_title)
    or public.has_contact_info(new.lessons) then
    raise exception 'contact_not_allowed';
  end if;
  return new;
end;
$$;

create trigger skills_block_contact
  before insert or update of custom_title, lessons on public.skills
  for each row execute function public.block_contact_in_skill();

create function public.block_contact_in_request()
returns trigger
language plpgsql set search_path = ''
as $$
begin
  if public.has_contact_info(new.message)
    or public.has_contact_info(array_to_string(new.goals, '|')) then
    raise exception 'contact_not_allowed';
  end if;
  return new;
end;
$$;

create trigger exchange_requests_block_contact
  before insert on public.exchange_requests
  for each row execute function public.block_contact_in_request();
