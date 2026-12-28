-- حلقة: البلاغات وطلبات الدعم والإشعارات، ودوال الطلبات والجلسات.

create table public.student_reports (
  id uuid primary key default gen_random_uuid(),
  reporter_id uuid references public.profiles (id) on delete set null,
  reported_id uuid references public.profiles (id) on delete set null,
  reason text not null check (reason in (
    'inappropriateBehavior', 'misleadingInfo', 'personalDataRequest', 'other'
  )),
  note text check (char_length(note) <= 150),
  status text not null default 'open' check (status in ('open', 'closed')),
  created_at timestamptz not null default now(),
  closed_at timestamptz,
  check (reason <> 'other' or char_length(trim(note)) > 0)
);

create table public.support_requests (
  id uuid primary key default gen_random_uuid(),
  requester_id uuid references public.profiles (id) on delete set null,
  type text not null check (type in (
    'reportStudent', 'reportContent', 'technicalIssue', 'inquiry'
  )),
  subject text not null check (char_length(subject) between 1 and 60),
  details text not null check (char_length(details) between 1 and 300),
  status text not null default 'inReview'
    check (status in ('inReview', 'resolved')),
  created_at timestamptz not null default now(),
  resolved_at timestamptz
);

-- يكتبها الخادم وحده (من الدوال والمشغلات)، والطالب يقرأ ويعلّم المقروء.
create table public.notifications (
  id uuid primary key default gen_random_uuid(),
  recipient_id uuid not null references public.profiles (id) on delete cascade,
  type text not null check (type in (
    'fullMatch', 'newRequest', 'sessionReminder', 'requestAccepted',
    'ratingRequired', 'pointsEarned', 'requestRejected', 'skillApproved',
    'reportUpdate'
  )),
  target_id text,
  -- مفاتيح NotificationModel: peer_username، my_teach_skill، session_at...
  payload jsonb not null default '{}',
  is_read boolean not null default false,
  created_at timestamptz not null default now()
);

create index notifications_recipient_idx
  on public.notifications (recipient_id, created_at desc);

create function public.notify(
  p_recipient uuid, p_type text, p_target text, p_payload jsonb
) returns void
language sql security definer set search_path = ''
as $$
  insert into public.notifications (recipient_id, type, target_id, payload)
  select p_recipient, p_type, p_target, p_payload
  where p_recipient is not null;
$$;

revoke execute on function public.notify(uuid, text, text, jsonb)
  from public, anon, authenticated;

create function public.username_of(p_user uuid)
returns text
language sql stable security definer set search_path = ''
as $$
  select username from public.profiles where id = p_user;
$$;

-- ─── إرسال الطلب: شروط المنتج على الخادم ───
create function public.validate_new_request()
returns trigger
language plpgsql security definer set search_path = ''
as $$
declare
  v_me public.profiles;
  v_peer public.profiles;
  v_goal text;
begin
  new.sender_id := auth.uid();
  new.status := 'pending';
  new.rejection_reason := null;
  new.rejection_note := null;
  new.responded_at := null;
  select * into v_me from public.profiles where id = new.sender_id;
  select * into v_peer from public.profiles where id = new.receiver_id;
  if v_me.id is null or v_peer.id is null then
    raise exception 'peer_not_found';
  end if;
  -- فصل الجنسين، ولا مطابقة بين مراحل، ولا طلب بين محظورين.
  if public.gender_of(v_me.id) is distinct from public.gender_of(v_peer.id)
    or v_me.stage is distinct from v_peer.stage
    or public.is_blocked_between(v_me.id, v_peer.id) then
    raise exception 'peer_not_allowed';
  end if;
  -- موعد مستقبلي خلال 30 يوماً (maxDaysAhead في الواجهة).
  if new.starts_at <= now() or new.starts_at > now() + interval '31 days' then
    raise exception 'invalid_schedule';
  end if;
  foreach v_goal in array new.goals loop
    if char_length(trim(v_goal)) not between 1 and 80 then
      raise exception 'invalid_goals';
    end if;
  end loop;
  return new;
end;
$$;

create trigger exchange_requests_validate
  before insert on public.exchange_requests
  for each row execute function public.validate_new_request();

create function public.notify_new_request()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  -- عند المستلم: مهارته التي سيعلّمها هي ما يريد المرسل تعلمه.
  perform public.notify(new.receiver_id, 'newRequest', new.id::text,
    jsonb_build_object(
      'peer_username', public.username_of(new.sender_id),
      'my_teach_skill', new.learn_skill,
      'my_learn_skill', new.teach_skill,
      'session_at', new.starts_at));
  return new;
end;
$$;

create trigger exchange_requests_notify
  after insert on public.exchange_requests
  for each row execute function public.notify_new_request();

-- ─── الرد على الطلب: قبول (ينشئ الجلسة) أو رفض بسبب إجباري ───
create function public.respond_to_request(
  p_request uuid, p_accept boolean,
  p_reason text default null, p_note text default null
) returns uuid
language plpgsql security definer set search_path = ''
as $$
declare
  r public.exchange_requests;
  v_session uuid;
  v_note text := nullif(trim(p_note), '');
begin
  select * into r from public.exchange_requests
  where id = p_request for update;
  if r.id is null or r.receiver_id is distinct from auth.uid() then
    raise exception 'request_not_found';
  end if;
  if r.status <> 'pending' then raise exception 'request_not_pending'; end if;
  if r.starts_at <= now() then raise exception 'request_expired'; end if;

  if p_accept then
    update public.exchange_requests
    set status = 'accepted', responded_at = now() where id = r.id;
    insert into public.sessions (request_id, sender_id, receiver_id,
      first_skill, second_skill, starts_at, duration_minutes, goals)
    values (r.id, r.sender_id, r.receiver_id, r.teach_skill, r.learn_skill,
      r.starts_at, r.duration_minutes, r.goals)
    returning id into v_session;
    perform public.notify(r.sender_id, 'requestAccepted', v_session::text,
      jsonb_build_object('peer_username', public.username_of(r.receiver_id),
        'my_teach_skill', r.teach_skill, 'my_learn_skill', r.learn_skill,
        'session_at', r.starts_at));
    return v_session;
  end if;

  if p_reason is null or (p_reason = 'other' and v_note is null) then
    raise exception 'reason_required';
  end if;
  update public.exchange_requests
  set status = 'rejected', responded_at = now(), rejection_reason = p_reason,
      rejection_note = case when p_reason = 'other' then v_note end
  where id = r.id;
  perform public.notify(r.sender_id, 'requestRejected', r.id::text,
    jsonb_build_object('peer_username', public.username_of(r.receiver_id),
      'my_teach_skill', r.teach_skill, 'my_learn_skill', r.learn_skill));
  return null;
end;
$$;

-- المرسل يلغي طلبه المنتظر قبل موعده.
create function public.cancel_request(p_request uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  update public.exchange_requests set status = 'cancelled'
  where id = p_request and sender_id = auth.uid()
    and status = 'pending' and starts_at > now();
  if not found then raise exception 'request_not_cancellable'; end if;
end;
$$;

-- أي طرف يلغي الجلسة القادمة قبل بدايتها بسبب إجباري.
-- TODO(notifications): لا يوجد نوع إشعار للإلغاء في التصميم بعد.
create function public.cancel_session(
  p_session uuid, p_reason text, p_note text default null
) returns void
language plpgsql security definer set search_path = ''
as $$
declare
  v_note text := nullif(trim(p_note), '');
begin
  if p_reason is null or (p_reason = 'other' and v_note is null) then
    raise exception 'reason_required';
  end if;
  update public.sessions
  set status = 'cancelled', cancelled_by = auth.uid(), cancelled_at = now(),
      cancel_reason = p_reason,
      cancel_note = case when p_reason = 'other' then v_note end
  where id = p_session and auth.uid() in (sender_id, receiver_id)
    and status = 'upcoming' and starts_at > now();
  if not found then raise exception 'session_not_cancellable'; end if;
end;
$$;

-- التقييم إلزامي للطرفين؛ تكتمل الجلسة حين يقيّم الاثنان.
create function public.submit_rating(
  p_session uuid, p_stars int, p_tags text[], p_note text default null
) returns void
language plpgsql security definer set search_path = ''
as $$
declare
  s public.sessions;
  v_note text := nullif(trim(p_note), '');
begin
  select * into s from public.sessions where id = p_session for update;
  if s.id is null or auth.uid() not in (s.sender_id, s.receiver_id) then
    raise exception 'session_not_found';
  end if;
  if s.status <> 'upcoming' or now() < s.starts_at then
    raise exception 'session_not_ratable';
  end if;
  if not p_tags <@ array['clearExplanation', 'punctual', 'patient',
    'goalsMet', 'usefulMaterials', 'late', 'unclearExplanation',
    'goalsMissed', 'connectionIssue', 'other']
    or ('other' = any (p_tags) and v_note is null) then
    raise exception 'invalid_rating';
  end if;
  insert into public.session_ratings (session_id, rater_id, stars, tags, note)
  values (s.id, auth.uid(), p_stars, p_tags,
    case when 'other' = any (p_tags) then v_note end);
  if (select count(*) from public.session_ratings where session_id = s.id) = 2
  then
    update public.sessions set status = 'completed', completed_at = now()
    where id = s.id;
  end if;
end;
$$;

-- ─── الاحتفاظ بالبيانات ───
-- تحذف ما تجاوز المدد في app_settings. تُجدول يومياً بعد تفعيل pg_cron:
--   select cron.schedule('halqa-purge', '0 3 * * *',
--     'select public.purge_expired_data()');
-- TODO(supabase): حذف ملفات المرفقات بعد attachment_retention_days يتم من
-- Edge Function عبر Storage API (الحذف من الجدول وحده لا يحذف الملف).
create function public.purge_expired_data()
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  v_chat int := (select value::int from public.app_settings
                 where key = 'chat_retention_days');
  v_reports int := (select value::int from public.app_settings
                    where key = 'report_retention_days_after_close');
begin
  delete from public.session_messages
  where created_at < now() - make_interval(days => v_chat);
  delete from public.student_reports
  where status = 'closed'
    and closed_at < now() - make_interval(days => v_reports);
end;
$$;

revoke execute on function public.purge_expired_data()
  from public, anon, authenticated;
