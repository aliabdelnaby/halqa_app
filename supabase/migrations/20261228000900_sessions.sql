-- حلقة: جلسات الطالب الحالي بشكل `SessionModel.fromMap`.
-- الجلسة «مكتملة» عند الطالب متى أرسل تقييمه (كالتطبيق)، حتى لو لم يقيّم
-- زميله بعد؛ وفي الجدول لا تكتمل إلا بتقييم الطرفين.

create function public.my_sessions()
returns jsonb
language sql stable security definer set search_path = ''
as $$
  select coalesce(jsonb_agg(row order by starts_at), '[]'::jsonb)
  from (
    select
      s.starts_at,
      jsonb_build_object(
        'id', s.id,
        'peer_id', p.id,
        'peer_name', coalesce(p.display_name, p.username),
        'peer_username', p.username,
        'first_skill', s.first_skill,
        'second_skill', s.second_skill,
        -- مرسل الطلب يعلّم أولاً.
        'i_teach_first', s.sender_id = auth.uid(),
        'starts_at', s.starts_at,
        'duration_minutes', s.duration_minutes,
        'goals', to_jsonb(s.goals),
        'status', case
          when s.status = 'cancelled' then 'cancelled'
          when s.status = 'completed' or exists (
            select 1 from public.session_ratings r
            where r.session_id = s.id and r.rater_id = auth.uid())
            then 'completed'
          else 'upcoming' end,
        'cancellation', case when s.status = 'cancelled' then
          jsonb_build_object('reason', s.cancel_reason,
            'note', s.cancel_note) end
      ) as row
    from public.sessions s
    -- جلسة حسابٍ محذوف لا تظهر (طرفه صار null).
    join public.profiles p on p.id = case when s.sender_id = auth.uid()
      then s.receiver_id else s.sender_id end
    where auth.uid() in (s.sender_id, s.receiver_id)
  ) t;
$$;

revoke execute on function public.my_sessions() from public, anon;
grant execute on function public.my_sessions() to authenticated;

-- دالة الإلغاء موجودة من قبل؛ نثبت صلاحيتها للمسجّل وحده.
revoke execute on function public.cancel_session(uuid, text, text)
  from public, anon;
grant execute on function public.cancel_session(uuid, text, text)
  to authenticated;
