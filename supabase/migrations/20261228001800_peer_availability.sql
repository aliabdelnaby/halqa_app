-- حلقة: أوقات الزميل المتاحة في صفحة طلب التبادل.
-- الأوقات لا تظهر في الملف العام، وسياسات availability_slots تمنع قراءتها
-- لغير صاحبها، فتقرؤها هذه الدالة بقواعد ظهور الملف العام نفسها (الجنس
-- والحظر)، وتعيد الشكل الذي يقرؤه WeeklyAvailabilityModel.fromMap.

create function public.peer_availability(p_student uuid)
returns jsonb
language sql stable security definer set search_path = ''
as $$
  select jsonb_build_object('slots', coalesce(jsonb_agg(
    jsonb_build_object('weekday', a.weekday, 'period', a.period)), '[]'))
  from public.availability_slots a
  where a.owner_id = p_student and p_student <> auth.uid()
    and public.same_gender(p_student)
    and not public.is_blocked_between(auth.uid(), p_student);
$$;

revoke execute on function public.peer_availability(uuid) from public, anon;
grant execute on function public.peer_availability(uuid) to authenticated;
