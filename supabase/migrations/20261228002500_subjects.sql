-- قائمة المواد في جدول بدل التطبيق، قائمة واحدة لكل المراحل. المدير يضيف
-- مادة أو يعدّلها من Table Editor (ولاحقاً من لوحة المدير):
--   id: معرّف إنجليزي ثابت بحروف صغيرة (يُحفظ في skills.subject_id فلا يُغيَّر).
--   subject_group: core (أساسية) أو elective (اختيارية).
--   icon_key: من مفاتيح skillIconData في التطبيق (calculate، science،
--     translate، study، terminal، design، robot، code، palette...)، وغيرها
--     يظهر بمصباح.
--   is_active = false يخفيها من قائمة الإضافة، وتبقى باسمها لمن أضافها.
-- الحذف ممنوع ما دام طالب أضافها (المفتاح الأجنبي)؛ أوقفها بـ is_active.

create table public.subjects (
  id text primary key check (id ~ '^[a-z0-9_]+$'),
  title text not null check (char_length(title) between 1 and 40),
  category_title text not null check (char_length(category_title) between 1 and 30),
  subject_group text not null check (subject_group in ('core', 'elective')),
  icon_key text not null,
  sort_order int not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

alter table public.subjects enable row level security;

create policy subjects_read on public.subjects
  for select to authenticated using (true);

grant select on public.subjects to authenticated;

insert into public.subjects
  (id, title, category_title, subject_group, icon_key, sort_order)
values
  ('math', 'الرياضيات', 'الرياضيات', 'core', 'calculate', 10),
  ('physics', 'الفيزياء', 'العلوم', 'core', 'science', 20),
  ('chemistry', 'الكيمياء', 'العلوم', 'core', 'science', 30),
  ('biology', 'الأحياء', 'العلوم', 'core', 'science', 40),
  ('english', 'اللغة الإنجليزية', 'اللغات', 'core', 'translate', 50),
  ('arabic', 'اللغة العربية', 'اللغات', 'core', 'study', 60),
  ('computer', 'الحاسب وتقنية المعلومات', 'التقنية', 'core', 'terminal', 70),
  ('digital_design', 'التصميم الرقمي', 'التصميم', 'elective', 'design', 80),
  ('robotics', 'الروبوتات', 'التقنية', 'elective', 'robot', 90);

-- مهارة بمعرّف مادة غير موجود تُرفض. not valid: لا يُفحص القديم.
alter table public.skills
  add constraint skills_subject_id_fkey foreign key (subject_id)
  references public.subjects (id) on update cascade not valid;
