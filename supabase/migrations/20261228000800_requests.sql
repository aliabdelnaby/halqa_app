-- حلقة: قراءة طلبات التبادل للطالب الحالي بشكل `ExchangeRequestItemModel.fromMap`.
-- المهارتان من وجهة نظره: المرسل يعلّم teach_skill، والمستلم يعلّم learn_skill.
-- «انتهى موعده» لا يُخزَّن: هو pending فات موعده.

create function public.my_exchange_requests(p_direction text)
returns jsonb
language sql stable security definer set search_path = ''
as $$
  select coalesce(jsonb_agg(row order by created_at desc), '[]'::jsonb)
  from (
    select
      r.created_at,
      jsonb_build_object(
        'id', r.id,
        'direction', p_direction,
        'peer_name', coalesce(p.display_name, p.username),
        -- الزميل من المرحلة نفسها دائماً (يتحقق منه مشغّل الإرسال).
        'peer_stage', coalesce(p.stage, me.stage),
        'peer_grade', coalesce(p.grade, me.grade),
        'my_teach_skill',
          case when p_direction = 'sent' then r.teach_skill else r.learn_skill end,
        'my_learn_skill',
          case when p_direction = 'sent' then r.learn_skill else r.teach_skill end,
        'starts_at', r.starts_at,
        'goals', to_jsonb(r.goals),
        'status', case
          when r.status = 'pending' and r.starts_at <= now() then 'expired'
          else r.status end,
        'rejection', case when r.status = 'rejected' then
          jsonb_build_object('reason', r.rejection_reason,
            'note', r.rejection_note) end
      ) as row
    from public.exchange_requests r
    join public.profiles me on me.id = auth.uid()
    -- طلب حسابٍ محذوف لا يظهر (طرفه صار null).
    join public.profiles p on p.id = case when p_direction = 'sent'
      then r.receiver_id else r.sender_id end
    where (p_direction = 'sent' and r.sender_id = auth.uid())
       or (p_direction = 'incoming' and r.receiver_id = auth.uid())
  ) t;
$$;

revoke execute on function public.my_exchange_requests(text) from public, anon;
grant execute on function public.my_exchange_requests(text) to authenticated;

-- دوال الرد والإلغاء موجودة من قبل؛ نثبت صلاحيتها للمسجّل وحده.
revoke execute on function public.respond_to_request(uuid, boolean, text, text)
  from public, anon;
grant execute on function public.respond_to_request(uuid, boolean, text, text)
  to authenticated;
revoke execute on function public.cancel_request(uuid) from public, anon;
grant execute on function public.cancel_request(uuid) to authenticated;
