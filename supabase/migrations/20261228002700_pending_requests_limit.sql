-- حد للطلبات المرسلة المنتظرة: 5 للطالب في وقت واحد، حتى لا يرسل لكل
-- زملائه دفعة واحدة. ينتظر الرد أو يلغي أحدها أولاً. المنتظر الذي فات موعده
-- لا يُحسب لأنه «انتهى موعده». الحد نفسه في الواجهة
-- (ExchangeRequestModel.maxPendingSent).

create or replace function public.limit_pending_requests()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  if (select count(*) from public.exchange_requests r
      where r.sender_id = auth.uid() and r.status = 'pending'
        and r.starts_at > now()) >= 5 then
    raise exception 'too_many_pending';
  end if;
  return new;
end;
$$;

revoke all on function public.limit_pending_requests() from public, anon;

drop trigger if exists exchange_requests_limit_pending
  on public.exchange_requests;
create trigger exchange_requests_limit_pending
  before insert on public.exchange_requests
  for each row execute function public.limit_pending_requests();
