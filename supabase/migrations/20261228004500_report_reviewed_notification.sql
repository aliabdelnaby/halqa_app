-- حلقة: إشعار «تمت مراجعة بلاغك» لصاحب بلاغ قائمة ⋮ حين يغلقه المدير،
-- بلا ذكر الإجراء المتخذ حفاظاً على خصوصية المُبلَّغ عنه. يُقرأ في مكانه
-- لأن هذه البلاغات لا تظهر في «بلاغاتي».

alter table public.notifications
  drop constraint notifications_type_check,
  add constraint notifications_type_check check (type in (
    'fullMatch', 'newRequest', 'sessionReminder', 'requestAccepted',
    'ratingRequired', 'pointsEarned', 'requestRejected', 'skillApproved',
    'reportUpdate', 'sessionCancelled', 'sessionMissed', 'skillRemoved',
    'announcement', 'bioRemoved', 'reportReviewed'
  ));

create function public.notify_report_closed()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  if new.status = 'closed' and old.status is distinct from 'closed'
     and new.reporter_id is not null then
    perform public.notify(new.reporter_id, 'reportReviewed', new.id::text,
      '{}'::jsonb);
  end if;
  return new;
end;
$$;

create trigger student_reports_closed
  after update of status on public.student_reports
  for each row execute function public.notify_report_closed();
