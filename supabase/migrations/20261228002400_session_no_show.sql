-- «زميلي لم يحضر»: بعد 15 دقيقة من بداية الجلسة، إن لم يرسل الزميل أي
-- رسالة منذ البداية ولم يقيّم أحد بعد، يلغي الحاضر الجلسة بسبب
-- `peerNoShow` فلا يأخذ أحد نقاطاً، ويصل للغائب إشعار «فاتتك جلسة».
-- لا عقوبة تلقائية؛ المدير يوقف الحساب يدوياً إن تكرر الغياب.

alter table public.sessions
  drop constraint sessions_cancel_reason_check,
  add constraint sessions_cancel_reason_check check (cancel_reason in
    ('scheduleConflict', 'emergency', 'other', 'peerNoShow'));

alter table public.notifications
  drop constraint notifications_type_check,
  add constraint notifications_type_check check (type in (
    'fullMatch', 'newRequest', 'sessionReminder', 'requestAccepted',
    'ratingRequired', 'pointsEarned', 'requestRejected', 'skillApproved',
    'reportUpdate', 'sessionCancelled', 'sessionMissed'
  ));

create function public.report_no_show(p_session uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  s public.sessions;
  v_peer uuid;
begin
  select * into s from public.sessions
  where id = p_session and auth.uid() in (sender_id, receiver_id)
    and status = 'upcoming'
  for update;
  if s.id is null or now() < s.starts_at + interval '15 minutes' then
    raise exception 'no_show_not_allowed';
  end if;

  v_peer := case when s.sender_id = auth.uid()
    then s.receiver_id else s.sender_id end;
  -- الزميل حضر إن كتب منذ البداية، والتقييم يعني أن الجلسة جرت.
  if exists (
    select 1 from public.session_messages m
    where m.session_id = s.id and m.sender_id = v_peer
      and m.created_at >= s.starts_at
  ) or exists (
    select 1 from public.session_ratings r where r.session_id = s.id
  ) then
    raise exception 'no_show_not_allowed';
  end if;

  update public.sessions
  set status = 'cancelled', cancelled_by = auth.uid(), cancelled_at = now(),
      cancel_reason = 'peerNoShow', cancel_note = null
  where id = s.id;

  perform public.notify(v_peer, 'sessionMissed', s.id::text,
    jsonb_build_object('peer_username', public.username_of(auth.uid()),
      'session_at', s.starts_at));
end;
$$;

revoke execute on function public.report_no_show(uuid) from public, anon;
grant execute on function public.report_no_show(uuid) to authenticated;
