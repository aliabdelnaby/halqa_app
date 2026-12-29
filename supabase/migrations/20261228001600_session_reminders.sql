-- حلقة: تذكير الجلسة قبل موعدها بـ 15 دقيقة لكل من الطرفين (إشعار
-- sessionReminder يفتح جلساتي). يُشغَّل كل دقيقة بـ pg_cron، ومن أغلق «تذكير
-- الجلسات» في الإعدادات لا يُكتب له (تتحقق منه notify).

create extension if not exists pg_cron;

create function public.send_session_reminders()
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  s record;
begin
  for s in
    select id, sender_id, receiver_id, starts_at from public.sessions
    where status = 'upcoming'
      and starts_at > now() and starts_at <= now() + interval '15 minutes'
  loop
    -- تذكير واحد لكل طرف: لا يتكرر في الدقائق التالية.
    if not exists (select 1 from public.notifications
                   where type = 'sessionReminder' and target_id = s.id::text
                     and recipient_id = s.sender_id) then
      perform public.notify(s.sender_id, 'sessionReminder', s.id::text,
        jsonb_build_object('peer_username', public.username_of(s.receiver_id),
          'session_at', s.starts_at));
    end if;
    if not exists (select 1 from public.notifications
                   where type = 'sessionReminder' and target_id = s.id::text
                     and recipient_id = s.receiver_id) then
      perform public.notify(s.receiver_id, 'sessionReminder', s.id::text,
        jsonb_build_object('peer_username', public.username_of(s.sender_id),
          'session_at', s.starts_at));
    end if;
  end loop;
end;
$$;

-- للخادم وحده (pg_cron)، لا يستدعيها التطبيق.
revoke execute on function public.send_session_reminders()
  from public, anon, authenticated;

select cron.schedule('halqa-session-reminders', '* * * * *',
  'select public.send_session_reminders()');
