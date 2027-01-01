-- حلقة: الكتابة قبل الموعد محدودة حتى لا يصير الشات قناة تواصل مفتوحة
-- لأيام بين طلاب المدارس. قبل البداية بأكثر من 15 دقيقة: رسالتان نصيتان
-- فقط لكل طرف (للتنسيق)، بلا مرفقات ولا صوت. ومن 15 دقيقة قبل البداية
-- تُفتح الكتابة كاملة. سطر لقطة الشاشة لا يُحسب ولا يُمنع.
-- القيم نفسها في SessionModel (writingOpensBefore وearlyMessagesLimit).

create function public.limit_early_messages()
returns trigger
language plpgsql security definer set search_path = ''
as $$
declare
  v_opens timestamptz;
begin
  -- محرر SQL (بيانات العرض) بلا قيود.
  if auth.uid() is null or new.kind = 'screenshot' then
    return new;
  end if;

  select s.starts_at - interval '15 minutes' into v_opens
  from public.sessions s where s.id = new.session_id;

  if v_opens is null or now() >= v_opens then
    return new;
  end if;

  if new.kind <> 'text' then
    raise exception 'early_text_only';
  end if;

  if (select count(*) from public.session_messages m
      where m.session_id = new.session_id
        and m.sender_id = new.sender_id
        and m.kind <> 'screenshot'
        and m.created_at < v_opens) >= 2 then
    raise exception 'early_limit_reached';
  end if;

  return new;
end;
$$;

create trigger session_messages_limit_early
  before insert on public.session_messages
  for each row execute function public.limit_early_messages();
