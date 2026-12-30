-- إشعار «تحديث على بلاغ» يذكر إن كان مع الحل رد من فريق الدعم (has_reply)،
-- فيختلف نصه في التطبيق. يحتاج عمود admin_reply من admin_reply_and_skills.
-- create or replace: المشغّل support_requests_resolved يبقى كما هو.

create or replace function public.notify_support_resolved()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  if new.status = 'resolved' and old.status is distinct from 'resolved' then
    new.resolved_at := now();
    perform public.notify(new.requester_id, 'reportUpdate', new.id::text,
      jsonb_build_object('has_reply', new.admin_reply is not null));
  end if;
  return new;
end;
$$;
