-- حلقة: مفاتيح «تفضيلات الإشعارات» في الإعدادات تمنع كتابة نوعها:
-- التطابق ← fullMatch، والطلبات والردود ← newRequest وrequestAccepted
-- وrequestRejected، وتذكير الجلسات ← sessionReminder. الباقي (تقييم مطلوب،
-- النقاط، تحديث البلاغ، مراجعة المهارة) يصل دائماً لأنه يخص حسابه.
-- «الظهور في التطابقات» تقرؤه match_candidates من قبل.

create or replace function public.notify(
  p_recipient uuid, p_type text, p_target text, p_payload jsonb
) returns void
language sql security definer set search_path = ''
as $$
  insert into public.notifications (recipient_id, type, target_id, payload)
  select p.id, p_type, p_target, p_payload
  from public.profiles p
  where p.id = p_recipient
    and case
      when p_type = 'fullMatch' then p.notify_matches
      when p_type in ('newRequest', 'requestAccepted', 'requestRejected')
        then p.notify_requests
      when p_type = 'sessionReminder' then p.notify_sessions
      else true
    end;
$$;

revoke execute on function public.notify(uuid, text, text, jsonb)
  from public, anon, authenticated;
