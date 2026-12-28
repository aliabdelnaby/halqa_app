-- حلقة: طلبات التبادل والجلسات والشات والتقييم.
-- الطالب لا يعدّل الحالة مباشرة: القبول والرفض والإلغاء والتقييم عبر دوال
-- (RPC) تتحقق من الشروط على الخادم.
-- عند حذف حساب تبقى الجلسة والرسائل عند الطرف الآخر بلا صاحبها (set null).

create table public.exchange_requests (
  id uuid primary key default gen_random_uuid(),
  sender_id uuid references public.profiles (id) on delete set null,
  receiver_id uuid references public.profiles (id) on delete set null,
  -- عناوين المهارتين كما كانت وقت الإرسال (المرسل يعلّم teach_skill أولاً).
  teach_skill text not null check (char_length(teach_skill) between 1 and 40),
  learn_skill text not null check (char_length(learn_skill) between 1 and 40),
  starts_at timestamptz not null,
  duration_minutes smallint not null default 60 check (duration_minutes = 60),
  goals text[] not null
    check (cardinality(goals) between 1 and 3),
  message text check (char_length(message) <= 300),
  -- «انتهى موعده» لا يُخزَّن: هو pending فات موعده (يُحسب عند القراءة).
  status text not null default 'pending'
    check (status in ('pending', 'accepted', 'rejected', 'cancelled')),
  rejection_reason text check (rejection_reason in
    ('scheduleNotSuitable', 'cannotTeachSkill', 'skillNotNeeded', 'other')),
  rejection_note text check (char_length(rejection_note) <= 150),
  responded_at timestamptz,
  created_at timestamptz not null default now(),
  check (sender_id is distinct from receiver_id)
);

create index exchange_requests_sender_idx on public.exchange_requests (sender_id);
create index exchange_requests_receiver_idx
  on public.exchange_requests (receiver_id);

create table public.sessions (
  id uuid primary key default gen_random_uuid(),
  request_id uuid unique references public.exchange_requests (id)
    on delete set null,
  -- مرسل الطلب يعلّم أولاً first_skill، ثم المستلم second_skill.
  sender_id uuid references public.profiles (id) on delete set null,
  receiver_id uuid references public.profiles (id) on delete set null,
  first_skill text not null,
  second_skill text not null,
  starts_at timestamptz not null,
  duration_minutes smallint not null default 60,
  goals text[] not null default '{}',
  status text not null default 'upcoming'
    check (status in ('upcoming', 'completed', 'cancelled')),
  cancelled_by uuid references public.profiles (id) on delete set null,
  cancel_reason text
    check (cancel_reason in ('scheduleConflict', 'emergency', 'other')),
  cancel_note text check (char_length(cancel_note) <= 150),
  cancelled_at timestamptz,
  completed_at timestamptz,
  created_at timestamptz not null default now()
);

create index sessions_sender_idx on public.sessions (sender_id);
create index sessions_receiver_idx on public.sessions (receiver_id);

create table public.session_messages (
  id uuid primary key default gen_random_uuid(),
  session_id uuid not null references public.sessions (id) on delete cascade,
  sender_id uuid references public.profiles (id) on delete set null,
  kind text not null check (kind in ('text', 'voice', 'image', 'file')),
  body text check (char_length(body) <= 1000),
  -- مسار الملف في حاوية session-attachments: <session_id>/<اسم>.
  attachment_path text,
  attachment_name text,
  -- 10 ميجا للملف كحد أقصى، والصوت حتى دقيقتين.
  attachment_size integer check (attachment_size <= 10485760),
  duration_ms integer check (duration_ms <= 120000),
  created_at timestamptz not null default now(),
  check ((kind = 'text') = (body is not null and attachment_path is null))
);

create index session_messages_session_idx
  on public.session_messages (session_id, created_at);

create table public.session_ratings (
  session_id uuid not null references public.sessions (id) on delete cascade,
  rater_id uuid not null references public.profiles (id) on delete cascade,
  stars smallint not null check (stars between 1 and 5),
  tags text[] not null default '{}',
  note text check (char_length(note) <= 150),
  created_at timestamptz not null default now(),
  primary key (session_id, rater_id)
);

-- ─── الحظر (هنا لأن شروط الطلب تقرؤه) ───
create table public.blocks (
  blocker_id uuid not null references public.profiles (id) on delete cascade,
  blocked_id uuid not null references public.profiles (id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (blocker_id, blocked_id),
  check (blocker_id <> blocked_id)
);

-- ─── أدوات ───
create function public.is_session_member(p_session uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.sessions
    where id = p_session and auth.uid() in (sender_id, receiver_id)
  );
$$;

-- الكتابة في الشات: عضو، والجلسة غير ملغاة، وقبل 24 ساعة من نهايتها.
create function public.can_write_session(p_session uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.sessions
    where id = p_session
      and auth.uid() in (sender_id, receiver_id)
      and status <> 'cancelled'
      and now() < starts_at
        + make_interval(mins => duration_minutes) + interval '24 hours'
  );
$$;

create function public.is_blocked_between(p_a uuid, p_b uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.blocks
    where (blocker_id = p_a and blocked_id = p_b)
       or (blocker_id = p_b and blocked_id = p_a)
  );
$$;
