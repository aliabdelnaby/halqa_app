-- المهارات المكتوبة بـ«أخرى» تتطابق بنصها، فكانت «الخط العربى» لا تتطابق مع
-- «الخط العربي». الآن تُقارن بعد توحيد الكتابة: الحروف اللاتينية الصغيرة،
-- وأ/إ/آ/ٱ ← ا، وى ← ي، وة ← ه، بلا تشكيل ولا تطويل ولا مسافات زائدة.
-- القاعدة نفسها في normalizeSkillTitle بالتطبيق.
-- ولا تُكتب بـ«أخرى» مادة موجودة في القائمة (بالعربي أو الإنجليزي)، لأن
-- المكتوبة لا تتطابق مع من اختار المادة نفسها من القائمة. التطبيق يقترح
-- اختيارها قبل الحفظ.

create function public.normalize_skill_title(p_title text)
returns text
language sql immutable set search_path = ''
as $$
  select btrim(regexp_replace(
    translate(
      regexp_replace(lower(p_title), '[\u064B-\u0652\u0670\u0640]', '', 'g'),
      'أإآٱىة', 'اااايه'),
    '\s+', ' ', 'g'));
$$;

grant execute on function public.normalize_skill_title(text) to authenticated;

-- التوقيع نفسه، فتبقى صلاحياته وكل الدوال التي تستدعيه في التطابق.
create or replace function public.skill_key(p_subject text, p_custom text)
returns text
language sql immutable set search_path = ''
as $$ select coalesce(p_subject, public.normalize_skill_title(p_custom)); $$;

create function public.block_custom_subject()
returns trigger
language plpgsql set search_path = ''
as $$
begin
  if new.custom_title is not null and exists (
    select 1 from public.subjects s
    where s.is_active
      and public.normalize_skill_title(new.custom_title) in (
        public.normalize_skill_title(s.title),
        public.normalize_skill_title(s.title_en))) then
    raise exception 'subject_exists';
  end if;
  return new;
end;
$$;

create trigger skills_custom_not_subject
  before insert or update of custom_title on public.skills
  for each row execute function public.block_custom_subject();
