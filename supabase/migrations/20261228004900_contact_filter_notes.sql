-- منع وسائل التواصل في الملاحظات التي يقرؤها الزميل: نص «سبب آخر» لرفض
-- الطلب وإلغاء الجلسة، وملاحظة «أخرى» في التقييم. القاعدة has_contact_info
-- نفسها، والتطبيق يعطّل التأكيد بخطأ تحت الحقل قبل الإرسال.

create function public.block_contact_in_rejection()
returns trigger
language plpgsql set search_path = ''
as $$
begin
  if public.has_contact_info(new.rejection_note) then
    raise exception 'contact_not_allowed';
  end if;
  return new;
end;
$$;

create trigger exchange_requests_block_contact_rejection
  before update of rejection_note on public.exchange_requests
  for each row execute function public.block_contact_in_rejection();

create function public.block_contact_in_cancel()
returns trigger
language plpgsql set search_path = ''
as $$
begin
  if public.has_contact_info(new.cancel_note) then
    raise exception 'contact_not_allowed';
  end if;
  return new;
end;
$$;

create trigger sessions_block_contact
  before update of cancel_note on public.sessions
  for each row execute function public.block_contact_in_cancel();

create function public.block_contact_in_rating()
returns trigger
language plpgsql set search_path = ''
as $$
begin
  if public.has_contact_info(new.note) then
    raise exception 'contact_not_allowed';
  end if;
  return new;
end;
$$;

create trigger session_ratings_block_contact
  before insert or update of note on public.session_ratings
  for each row execute function public.block_contact_in_rating();

