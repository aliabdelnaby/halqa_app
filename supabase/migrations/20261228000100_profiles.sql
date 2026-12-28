-- حلقة: الحسابات والأدوار والإعدادات العامة.
-- القيم النصية المقيدة (stage، role...) تطابق أسماء enum في Dart حتى يعمل
-- byName مباشرة في fromMap.

-- ─── الإعدادات القابلة للتعديل (مدد الاحتفاظ وغيرها) ───
-- لا تُكتب المدد داخل الكود: تُقرأ من هنا ويعدّلها المدير.
create table public.app_settings (
  key text primary key,
  value jsonb not null,
  updated_at timestamptz not null default now()
);

insert into public.app_settings (key, value) values
  -- بالأيام. قيم مقترحة معتمدة مبدئياً وتُراجع قبل الإطلاق.
  ('chat_retention_days', '90'),
  ('attachment_retention_days', '30'),
  ('report_retention_days_after_close', '365');

-- ─── الملف العام ───
-- البريد يبقى في auth.users وحده ولا يُنسخ هنا.
create table public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  username text not null
    check (username ~ '^[A-Za-z0-9_]{3,20}$'),
  -- كل حساب طالب؛ المدير يُعيَّن يدوياً من لوحة Supabase فقط.
  role text not null default 'student' check (role in ('student', 'admin')),
  display_name text check (char_length(display_name) <= 61),
  bio text check (char_length(bio) <= 150),
  school_name text check (char_length(school_name) <= 60),
  stage text check (stage in ('primary', 'intermediate', 'secondary')),
  grade smallint check (grade between 1 and 6),
  class_section text check (char_length(class_section) <= 10),
  contact_channel text not null default 'email'
    check (contact_channel in ('email', 'phone')),
  consents_accepted_at timestamptz,
  show_in_matching boolean not null default true,
  notify_matches boolean not null default true,
  notify_requests boolean not null default true,
  notify_sessions boolean not null default true,
  monthly_goal smallint check (monthly_goal between 1 and 10),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (
    stage is null
    or (stage = 'primary' and grade between 1 and 6)
    or (stage in ('intermediate', 'secondary') and grade between 1 and 3)
  )
);

-- اسم المستخدم فريد بلا اعتبار لحالة الحروف.
create unique index profiles_username_key on public.profiles (lower(username));

-- ─── البيانات الداخلية (لا تظهر لأي طالب آخر) ───
-- منفصلة حتى لا تكشفها سياسة قراءة الملف العام.
create table public.student_private (
  id uuid primary key references public.profiles (id) on delete cascade,
  gender text not null check (gender in ('male', 'female')),
  birth_date date check (birth_date > date '2000-01-01')
);

-- ─── الأوقات المتاحة ───
create table public.availability_slots (
  owner_id uuid not null references public.profiles (id) on delete cascade,
  -- بترقيم DateTime في Dart: 1 = الاثنين ... 7 = الأحد.
  weekday smallint not null check (weekday between 1 and 7),
  period text not null
    check (period in ('afternoon', 'lateAfternoon', 'evening')),
  primary key (owner_id, weekday, period)
);

-- ─── مهاراتي ───
create table public.skills (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references public.profiles (id) on delete cascade,
  kind text not null check (kind in ('teach', 'learn')),
  -- من قائمة المواد، أو null مع اسم مكتوب بـ«أخرى».
  subject_id text,
  custom_title text check (char_length(custom_title) between 1 and 40),
  level text not null default 'beginner'
    check (level in ('beginner', 'intermediate', 'advanced')),
  lessons text check (char_length(lessons) <= 150),
  created_at timestamptz not null default now(),
  check ((subject_id is null) <> (custom_title is null)),
  -- مهارة التعلم مستواها «مبتدئ» دائماً.
  check (kind = 'teach' or level = 'beginner')
);

-- لا تتكرر المادة نفسها في قائمة واحدة.
create unique index skills_unique_per_kind
  on public.skills (owner_id, kind, coalesce(subject_id, lower(custom_title)));

-- ─── أدوات مساعدة للصلاحيات ───
-- security definer حتى لا تدخل السياسات في حلقة عند قراءة profiles.
create function public.is_staff()
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.profiles
    where id = auth.uid() and role = 'admin'
  );
$$;

create function public.gender_of(p_user uuid)
returns text
language sql stable security definer set search_path = ''
as $$
  select gender from public.student_private where id = p_user;
$$;

-- فصل تام بين الطلاب والطالبات: لا يرى الطالب إلا من جنسه.
create function public.same_gender(p_user uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select public.gender_of(p_user) = public.gender_of(auth.uid());
$$;

-- ─── إنشاء الملف تلقائياً عند التسجيل ───
-- signUp يرسل username وgender في البيانات الإضافية. الدور لا يُقرأ منها
-- أبداً، فلا يستطيع أحد تسجيل نفسه مديراً.
create function public.handle_new_user()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  insert into public.profiles (id, username)
  values (new.id, new.raw_user_meta_data ->> 'username');
  insert into public.student_private (id, gender)
  values (new.id, new.raw_user_meta_data ->> 'gender');
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- ─── حماية الأعمدة التي لا يغيّرها الطالب بنفسه ───
create function public.protect_profile_columns()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  -- auth.uid() فارغ في لوحة Supabase ودوال الخادم: تعيين المدير يتم من هناك.
  if auth.uid() is null or public.is_staff() then
    new.updated_at := now();
    return new;
  end if;
  if new.role is distinct from old.role then
    raise exception 'role_change_not_allowed';
  end if;
  -- المرحلة والصف تُحدَّدان مرة في التسجيل، وتغييرهما عبر فريق الدعم.
  if old.stage is not null and (
    new.stage is distinct from old.stage
    or new.grade is distinct from old.grade
  ) then
    raise exception 'stage_change_not_allowed';
  end if;
  if old.consents_accepted_at is not null
    and new.consents_accepted_at is distinct from old.consents_accepted_at then
    raise exception 'consents_change_not_allowed';
  end if;
  new.updated_at := now();
  return new;
end;
$$;

create trigger profiles_protect_columns
  before update on public.profiles
  for each row execute function public.protect_profile_columns();

create function public.protect_private_columns()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  if auth.uid() is null or public.is_staff() then return new; end if;
  -- الجنس يُختار في إنشاء الحساب فقط، وتاريخ الميلاد مرة واحدة.
  if new.gender is distinct from old.gender
    or (old.birth_date is not null
      and new.birth_date is distinct from old.birth_date) then
    raise exception 'private_change_not_allowed';
  end if;
  return new;
end;
$$;

create trigger student_private_protect_columns
  before update on public.student_private
  for each row execute function public.protect_private_columns();

-- ─── اسم المستخدم ───
-- متاح قبل الدخول (للتسجيل وتعديل الملف). لا يكشف إلا نعم أو لا.
create function public.username_available(p_username text)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select not exists (
    select 1 from public.profiles
    where lower(username) = lower(p_username)
      and id is distinct from auth.uid()
  );
$$;

-- يستخدمها خادم الدخول وحده (Edge Function بمفتاح الخدمة)، فالتطبيق
-- لا يرى البريد أبداً.
create function public.email_for_username(p_username text)
returns text
language sql stable security definer set search_path = ''
as $$
  select u.email
  from public.profiles p
  join auth.users u on u.id = p.id
  where lower(p.username) = lower(p_username);
$$;

revoke execute on function public.email_for_username(text)
  from public, anon, authenticated;
grant execute on function public.email_for_username(text) to service_role;
