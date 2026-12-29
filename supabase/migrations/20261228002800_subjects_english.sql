-- أسماء المواد وتصنيفاتها بالإنجليزية، تظهر حين تكون لغة التطبيق الإنجليزية.
-- اختيارية: المادة التي يضيفها المدير بلا اسم إنجليزي تظهر بالعربي.
-- الطلبات والجلسات تحفظ اسم المادة بالعربي دائماً (يحوّله التطبيق قبل
-- الإرسال) حتى يراها الطرفان بالاسم نفسه أياً كانت لغتهما.

alter table public.subjects
  add column if not exists title_en text
    check (char_length(title_en) between 1 and 40),
  add column if not exists category_title_en text
    check (char_length(category_title_en) between 1 and 30);

update public.subjects s
set title_en = v.title_en, category_title_en = v.category_title_en
from (values
  ('math', 'Mathematics', 'Mathematics'),
  ('physics', 'Physics', 'Science'),
  ('chemistry', 'Chemistry', 'Science'),
  ('biology', 'Biology', 'Science'),
  ('english', 'English Language', 'Languages'),
  ('arabic', 'Arabic Language', 'Languages'),
  ('computer', 'Computer & IT', 'Technology'),
  ('digital_design', 'Digital Design', 'Design'),
  ('robotics', 'Robotics', 'Technology')
) as v(id, title_en, category_title_en)
where s.id = v.id;
