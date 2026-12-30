-- حلقة: إعلان من المدير يصل إشعاراً داخل التطبيق لكل الطلاب أو لفئة منهم
-- (طلاب أو طالبات، ومرحلة). يصل دائماً ولو أغلق الطالب أنواع الإشعارات،
-- لا يصل للموقوف ولا لمن لم يكمل التسجيل. نصه كما كتبه المدير.

alter table public.notifications
  drop constraint notifications_type_check,
  add constraint notifications_type_check check (type in (
    'fullMatch', 'newRequest', 'sessionReminder', 'requestAccepted',
    'ratingRequired', 'pointsEarned', 'requestRejected', 'skillApproved',
    'reportUpdate', 'sessionCancelled', 'sessionMissed', 'skillRemoved',
    'announcement'
  ));

-- مستلمو الإعلان. null في الجنس أو المرحلة = الكل. داخلية لدالتي المدير.
create function public.announcement_recipients(p_gender text, p_stage text)
returns setof uuid
language sql stable security definer set search_path = ''
as $$
  select p.id
  from public.profiles p
  join public.student_private sp on sp.id = p.id
  where p.role = 'student'
    and p.consents_accepted_at is not null
    and p.suspended_at is null
    and (p_gender is null or sp.gender = p_gender)
    and (p_stage is null or p.stage = p_stage);
$$;

-- عدد من سيصلهم الإعلان، يظهر للمدير قبل الإرسال.
create function public.admin_announcement_audience(
  p_gender text, p_stage text
) returns integer
language plpgsql stable security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  return (select count(*)
    from public.announcement_recipients(p_gender, p_stage));
end;
$$;

-- يرسل الإعلان ويرجع عدد من وصلهم.
create function public.admin_send_announcement(
  p_title text, p_body text, p_gender text, p_stage text
) returns integer
language plpgsql security definer set search_path = ''
as $$
declare
  v_title text := trim(p_title);
  v_body text := trim(p_body);
  v_count integer;
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  if char_length(v_title) not between 1 and 60
    or char_length(v_body) not between 1 and 300 then
    raise exception 'invalid_announcement';
  end if;
  insert into public.notifications (recipient_id, type, payload)
  select r, 'announcement', jsonb_build_object('title', v_title, 'body', v_body)
  from public.announcement_recipients(p_gender, p_stage) r;
  get diagnostics v_count = row_count;
  return v_count;
end;
$$;

revoke execute on function public.announcement_recipients(text, text)
  from public, anon, authenticated;
revoke execute on function public.admin_announcement_audience(text, text)
  from public, anon;
revoke execute on function public.admin_send_announcement(text, text, text, text)
  from public, anon;

grant execute on function public.admin_announcement_audience(text, text)
  to authenticated;
grant execute on function public.admin_send_announcement(text, text, text, text)
  to authenticated;
