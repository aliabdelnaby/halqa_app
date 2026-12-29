-- حلقة: حين يغيّر المدير طلب الدعم إلى «تم الحل» (من لوحة Supabase) يُسجَّل
-- وقت الحل ويصل لصاحبه إشعار «تحديث على بلاغ» يفتح «بلاغاتي».

create function public.notify_support_resolved()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  if new.status = 'resolved' and old.status is distinct from 'resolved' then
    new.resolved_at := now();
    perform public.notify(new.requester_id, 'reportUpdate', new.id::text,
      '{}'::jsonb);
  end if;
  return new;
end;
$$;

create trigger support_requests_resolved
  before update on public.support_requests
  for each row execute function public.notify_support_resolved();
