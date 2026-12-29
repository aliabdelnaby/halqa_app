-- حلقة: إشعارات التقييم والنقاط، وإلغاء ما بين الطرفين عند الحظر.

-- ─── التقييم: نفس الشروط السابقة، مع إشعارين ───
-- أول من يقيّم يُشعر زميله بـ«تقييم مطلوب»، وباكتمال الجلسة يحصل الطرفان
-- على «نقاط جديدة».
-- TODO(points): 100 نقطة لكل تبادل مؤقتاً، كما في account_stats وmy_achievements.
create or replace function public.submit_rating(
  p_session uuid, p_stars int, p_tags text[], p_note text default null
) returns void
language plpgsql security definer set search_path = ''
as $$
declare
  s public.sessions;
  v_note text := nullif(trim(p_note), '');
  v_peer uuid;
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
  v_peer := case when s.sender_id = auth.uid() then s.receiver_id
            else s.sender_id end;
  if (select count(*) from public.session_ratings where session_id = s.id) = 2
  then
    update public.sessions set status = 'completed', completed_at = now()
    where id = s.id;
    perform public.notify(s.sender_id, 'pointsEarned', s.id::text,
      jsonb_build_object('points', 100));
    perform public.notify(s.receiver_id, 'pointsEarned', s.id::text,
      jsonb_build_object('points', 100));
  else
    perform public.notify(v_peer, 'ratingRequired', s.id::text,
      jsonb_build_object('peer_username', public.username_of(auth.uid())));
  end if;
end;
$$;

revoke execute on function public.submit_rating(uuid, int, text[], text)
  from public, anon;
grant execute on function public.submit_rating(uuid, int, text[], text)
  to authenticated;

-- ─── الحظر: يلغي الطلبات المنتظرة والجلسات التي لم تبدأ بين الطرفين ───
-- الجلسة الجارية أو المنتهية تبقى حتى يُقيَّم. سبب الإلغاء «other» بلا نص،
-- والواجهة لا تعرض السبب، فلا يعرف المحظور أنه حُظر.
create function public.cancel_on_block()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  update public.exchange_requests
  set status = 'cancelled', responded_at = now()
  where status = 'pending'
    and ((sender_id = new.blocker_id and receiver_id = new.blocked_id)
      or (sender_id = new.blocked_id and receiver_id = new.blocker_id));
  update public.sessions
  set status = 'cancelled', cancelled_by = new.blocker_id,
      cancelled_at = now(), cancel_reason = 'other', cancel_note = null
  where status = 'upcoming' and starts_at > now()
    and ((sender_id = new.blocker_id and receiver_id = new.blocked_id)
      or (sender_id = new.blocked_id and receiver_id = new.blocker_id));
  return new;
end;
$$;

create trigger blocks_cancel_between
  after insert on public.blocks
  for each row execute function public.cancel_on_block();
