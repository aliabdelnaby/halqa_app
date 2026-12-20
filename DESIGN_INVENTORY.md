# Design Inventory — HALQA-APP (Figma)

> المصدر: ملف Figma `HALQA-APP` (صفحة واحدة: Page 1، و46 frame).
> الطريقة: مسح برمجي read-only لكل الـ frames عبر Figma Plugin API (fills، strokes، effects، text segments، radii، auto-layout)، مع screenshots للتحقق البصري.
> التاريخ: 2026-12-19. لم يُعدَّل أي ملف في المشروع غير هذا التقرير.

**ملاحظات عامة مهمة قبل القراءة:**
- الملف **لا يحتوي** على Components ولا Instances ولا Variables ولا Paint/Text/Effect Styles. كل الشاشات frames عادية مستوردة من HTML (Stitch). لذلك كل القيم هنا مستخرجة من الطبقات مباشرة (raw values).
- بسبب الاستيراد من HTML تظهر قيم spacing غريبة (مثل 63، 103، 121) هي نتاج layout وليست tokens مقصودة. اعتمدت فقط القيم المتكررة.
- وصلت لحد استدعاءات Figma MCP (Starter plan) أثناء التصوير، فـ screenshots بعض الشاشات لم تكتمل (انظر القسم 5 و9).

---

## 1. Colors

### 1.1 الألوان المستخدمة فعلياً (مرتبة بعدد الاستخدام)

| Hex | الاسم المقترح (semantic) | الاستخدام | العدد / الشاشات |
|---|---|---|---|
| `#0B1C30` | `textPrimary` (onSurface) | النص الأساسي والعناوين، أيقونات داكنة | 1165 text + 25 icon / 44 frame |
| `#494551` | `textSecondary` (onSurfaceVariant) | النصوص الثانوية، أيقونات غير نشطة، تسميات الـ bottom nav | 253 text + 58 icon / 45 |
| `#FFFFFF` | `surfaceCard` (surfaceContainerLowest) / `onPrimary` | خلفية البطاقات والـ header والـ nav، نص فوق التدرّج | 334 bg + 92 text / 45 |
| `#F8F9FF` | `background` (surface) | خلفية الشاشات | 97 / 45 |
| `#E7E0EF` | `border` (outlineVariant الفعلي) | حدود البطاقات والـ header والـ nav والفواصل | 294 stroke / 44 |
| `#3B1E78` | `primary` | الأزرار الصلبة، الروابط، التبويب النشط، اسم «حلقة»، بداية التدرّج | 125 text + 47 icon + 28 bg + 14 stroke / 34 |
| `#006A68` | `secondary` (teal) | روابط ثانوية، الرئيسية النشطة، حلقة الـ avatar، نهاية التدرّج | 117 text + 57 icon + 21 stroke + 14 bg / 34 |
| `#F6EDFF` | `primarySoft` (purpleSoft) | خلفية أزرار الأيقونات، tabs، حقول البحث، chips | 106 / 37 |
| `#E6FAF9` | `secondarySoft` (turquoiseSoft) | chips «أريد تعلمها»، أيقونات ملونة | 46 / 19 |
| `#0FB5B3` | `accent` (turquoiseBright) | أيقونات مميزة، شاشة البداية | 19 icon + 1 bg / 18 |
| `#CBC4D3` | `inputBorder` (outlineVariant في ملف md) | حدود حقول الإدخال، نقاط onboarding | 35 stroke + 6 bg / 11 |
| `#E9DDFF` | `primaryContainerSoft` (surfaceContainer) | chips «أستطيع تعليمها»، شارات | 9 / 6 |
| `#003736` | `onSecondarySoft` | نص داخل chips التركواز | 20 text / 9 |
| `#BEFFDB` | `successContainer` | شارة «متوافق»، إشعار الخصوصية | 17 / 11 |
| `#002113` | `onSuccessContainer` | نص وأيقونات داخل successContainer | 13 text + 7 icon / 8 |
| `#006C49` | `success` | أيقونات صح، نص نجاح | 6 icon + 2 text |
| `#FFEEDE` | `warningContainer` | شارات «قيد الانتظار» | 4 bg (+2 @60%) |
| `#2A1700` | `onWarningContainer` | نص الشارات التحذيرية | 23 text / 5 |
| `#BA1A1A` | `error` | زر الرفض (outline)، نقطة الإشعارات الحمراء | 7 text + 6 stroke + 2 bg |
| `#FFDAD6` | `errorContainer` | شارة «مرفوض» | 3 bg (+4 @30%) |
| `#93000A` | `onErrorContainer` | نص الشارة المرفوضة | 3 text |
| `#7A7582` | `textHint` (outline) | placeholder داخل الحقول | 2 text (شاشة 05 فقط) |
| `#6B7280` | ⚠️ خارج النظام | حدود checkbox/radio، قائمة «رمز الدولة» | 12 text + 11 stroke / 6 frames (09، 14، 17، 19، 20، 23، 27) |

**ألوان شفافة (overlays):** `#FFFFFF@0.15` (chips فوق التدرّج)، `#FFFFFF@0.20` (header الصفحات القانونية)، `#F6EDFF@0.60` و`#E6FAF9@0.60` (بطاقات الموافقة في 27)، `#3B1E78@0.20` و`#006A68@0.20` (حدود بطاقات الموافقة)، `#FFFFFF@0.00` (طبقات shadow فارغة من الاستيراد، تُتجاهل).

### 1.2 التدرّجات (Gradients)

| التدرّج | العدد | أين |
|---|---|---|
| `#3B1E78 → #006A68` (linear، خطّين) | 54 / 37 frame | الزر الرئيسي، البانرات، الدائرة الوسطى في الـ nav، صندوق الشعار |
| `#3B1E78 → #00706B (55%) → #12B5B0` | 14 / 14 frame | رمز الشعار داخل الـ headers (مرة في كل شاشة) |
| `#3B1E78 → #006A68 (50%) → #0FB5B3` | 3 | أيقونة التطبيق BR-07، شعار البداية BR-08، شاشة البداية 00 |

### 1.3 ألوان متقاربة (Near-duplicates) — تحتاج قرارك ⚠️

| المجموعة | القيم | الملاحظة |
|---|---|---|
| Teal | `#006A68` (شاشات UI، ملف md) ↔ `#00706B` (Logo Usage Guidelines «Deep Teal Green» + منتصف تدرّج الشعار) | فرق بسيط. الشاشات كلها تستخدم `#006A68`. الشعار يستخدم `#00706B`. |
| Turquoise | `#0FB5B3` (UI، ملف md) ↔ `#12B5B0` (Guidelines «Turquoise» + نهاية تدرّج الشعار) | نفس الحالة. |
| Gray | `#6B7280` ↔ `#7A7582` (outline) ↔ `#494551` | `#6B7280` لون Tailwind افتراضي دخل مع الاستيراد، غالباً غير مقصود. |
| Border | `#E7E0EF` (حدود البطاقات) ↔ `#CBC4D3` (حدود الحقول) | مختلفان عن قصد على الأرجح (بطاقة مقابل حقل). |

### 1.4 ألوان في ملف md غير مستخدمة في أي شاشة
`#250060` (primary في md)، `#8BF0ED`، `#002221`، `#DDE1FF`، `#D0BCFF`، `#CBDBF5`، `#213145`، `#EAF1FF`، `#855300` (warning نفسه)، `#0F2547` (navy المذكور في نص md).

---

## 2. Typography

### 2.1 الأنماط المستخدمة فعلياً

| Font | Weight | Size / Line height | العدد | الاسم المقترح | ملاحظة |
|---|---|---|---|---|---|
| IBM Plex Sans Arabic | Regular 400 | 12 / 19.5 | 937 | `legalBody` | نصوص الصفحات القانونية (SH-LEGAL-02..05، 27) |
| IBM Plex Sans Arabic | SemiBold 600 | 12 / 16 | 211 | `labelMedium` | تسميات، chips، nav labels |
| Cairo | SemiBold 600 | 16 / 24 | 187 | `titleMedium` | عناوين البطاقات والصفوف |
| IBM Plex Sans Arabic | Regular 400 | 12 / 18 | 153 | `bodySmall` | الوصف الثانوي |
| Cairo | SemiBold 600 | 12 / 16 | 83 | `labelCairo` ⚠️ | شارات وروابط بخط Cairo (غير موجود في md) |
| IBM Plex Sans Arabic | SemiBold 600 | 14 / 20 | 41 | `labelLarge` | نص الأزرار |
| Source Code Pro | SemiBold 600 | 12 / 16 | 38 | `monoSmall` | أرقام صغيرة، أكواد |
| Cairo | Bold 700 | 18 / 26 | 30 | `titleLarge` | عناوين الأقسام |
| Cairo | SemiBold 600 | 14 / 20 | 24 | `titleSmall` ⚠️ | غير موجود في md |
| IBM Plex Sans Arabic | Regular 400 | 14 / 22 | 16 | `bodyMedium` | |
| Cairo | SemiBold 600 | 12 / 18 | 16 | ⚠️ قريب من `labelCairo` | |
| Cairo | Bold 700 | 20 / 28 | 14 | `headlineMedium` | |
| Source Code Pro | SemiBold 600 | 18 / auto | 12 | `monoOtp` | خانات OTP (11، 21) |
| IBM Plex Sans Arabic | Regular 400 | 14 / auto | 10 | `inputText` | نص وplaceholder الحقول |
| IBM Plex Sans Arabic | **Bold 700** | 12 / 18 و12 / 19.5 | 17 | `bodySmallStrong` | ⚠️ وزن غير موجود في md |
| Cairo | Bold 700 | 20 / 25 | 6 | ⚠️ | عنوان header السياقي (تعارض مع 20/28) |
| Cairo | Bold 700 | 18 / 18 | 6 | `brandWordmark` | كلمة «حلقة» في الـ header |
| Cairo | Bold 700 | 24 / 32 | 5 | `headlineLarge` | |
| Cairo | ExtraBold 800 | 28 / 36 | 4 | `displayMedium` | عناوين onboarding |
| Cairo | ExtraBold 800 | 36 / 45 | 1 | `displayLarge` | شاشة البداية (md يقول 44) |
| IBM Plex Sans Arabic | Regular 400 | 16 / 24 | 1 | `bodyLarge` | شبه غير مستخدم |
| IBM Plex Sans Arabic | SemiBold 600 | 16 / 24، letterSpacing 0.4 | 1 | — | الوحيد بـ letterSpacing ≠ 0 (شاشة 00) |
| Source Code Pro | SemiBold 600 | 14، 16، 18 بارتفاعات مختلفة | ~9 | `mono*` | |

- **letterSpacing:** صفر في كل النصوص تقريباً.
- **caption:** لا يوجد مستوى أصغر من 12px في التصميم.

### 2.2 تغطية ملفات الخطوط في `assets/fonts`

| Font / Weight | مستخدم في التصميم؟ | موجود في المشروع؟ |
|---|---|---|
| Cairo Regular 400 | ❌ لا (0 استخدام) | ✅ |
| Cairo SemiBold 600 | ✅ | ✅ |
| Cairo Bold 700 | ✅ | ✅ |
| Cairo ExtraBold 800 | ✅ | ✅ |
| IBM Plex Sans Arabic Regular 400 | ✅ | ✅ |
| IBM Plex Sans Arabic SemiBold 600 | ✅ | ✅ |
| **IBM Plex Sans Arabic Bold 700** | ✅ (17 مرة) | ❌ **ناقص** (موجود في zip بالـ Downloads) |
| **Source Code Pro SemiBold 600** | ✅ (~62 مرة) | ❌ **ناقص** (غير موجود عندك) |

---

## 3. Spacing & Dimensions

### 3.1 Spacing (gap / padding)
- **Gaps شائعة:** `4` (305)، `8` (239)، `12` (118)، `16` (32). ونادراً `5`، `7`، `14` (الصفحات القانونية).
- **Paddings شائعة:** `16` (613)، `12` (589)، `8` (345)، `4` (316)، `20` (257 — هامش الصفحة)، `24` (46).
- **`112`:** padding سفلي للمحتوى فوق الـ bottom nav (9 شاشات).
- **`17`:** padding البطاقات = 16 + 1px border.
- **الـ scale المقترح:** `4, 8, 12, 16, 20, 24` (+ `pageMargin = 20`، `navClearance = 112`).

### 3.2 Border radius
| القيمة | العدد | الاستخدام |
|---|---|---|
| `24` | 265 | البطاقات، البانرات، حاويات tabs |
| `16` | 201 | الأزرار، التبويبات، صندوق الشعار |
| `9999` (pill) | 180 | chips، avatars، أزرار الأيقونات الدائرية |
| `12` | 41 | حقول الإدخال |
| `10` | 15 | الـ toggle والـ checkbox (ST-58، 27) |

ملاحظة: md يذكر `6` (sm) وهي غير مستخدمة.

### 3.3 Borders
- `1px` هو السائد (310). ألوانه: `#E7E0EF` للبطاقات و`#CBC4D3` للحقول.
- `1.5px` في الصفحات القانونية.
- `2px` في tabs شاشات الطلبات.
- `1.6px` و`2.25px` وقيم أكبر: strokes داخل الأيقونات والشعارات، وليست borders.

### 3.4 Shadows (كلها أسود بشفافية — نمط Tailwind)
| الاسم المقترح | القيمة | العدد |
|---|---|---|
| `shadowSm` | `0 1 2 0 #000@5%` | 159 (أزرار) |
| `shadowMd` (card) | `0 4 6 -1 #000@10%` + `0 2 4 -2 #000@10%` | 89 / 44 frame (البطاقات) |
| `shadowLg` (nav) | `0 10 15 -3 #000@10%` + `0 4 6 -4 #000@10%` | 12 (الـ bottom nav) |
| `shadowXl` | `0 20 25 -5` + `0 8 10 -6` (@10%) | 1 (شاشة البداية) |
| Rings (box-shadow spread) | `2px #006A68` (حلقة avatar)، `4px #F8F9FF` (حلقة زر الـ nav الأوسط)، `2px #E7E0EF`، `2px #FFFFFF` | ~33 |

⚠️ md يذكر ظلاً «navy» (`0 8 24 -6 rgba(15,37,71,.08)`) **غير مستخدم** في أي شاشة.

### 3.5 ارتفاعات المكونات
| المكوّن | الارتفاع |
|---|---|
| App header (عادي) | 65 (أبيض + border سفلي) |
| Bottom nav | 65 |
| زر الـ nav الأوسط (التطابقات) | دائرة 48 مرفوعة 20px |
| Primary button | 44 |
| أزرار صغيرة (قبول/رفض) | 32–34 |
| Text field | 48 (ونسخة 44 في شاشة 23) |
| Search / soft input | 36 |
| Textarea | 80 |
| Icon button دائري | 36 (و40 لزر الرجوع) |
| Avatar | 36 / 48 / 56 / 96 |
| Segmented tabs | الحاوية 46–50، والتبويب 36–40 |
| Toggle | 18 |
| Checkbox / radio | 16 |

---

## 4. Images & SVGs

### 4.1 الشعارات (vectors، تُصدَّر SVG) — الأسماء من Figma نفسه

| Frame | اسم الملف المطلوب | حجم الـ frame |
|---|---|---|
| BR-01 Primary Symbol | `halqa_symbol.svg` | 320×342 |
| BR-02 Arabic Logo | `halqa_logo_arabic.svg` | 320×342 |
| BR-03 Bilingual Logo | `halqa_logo_bilingual.svg` | 320×324 |
| BR-04 Horizontal Logo | `halqa_logo_horizontal.svg` | 380×324 |
| BR-05 Monochrome Dark | `halqa_logo_dark.svg` | 320×366 |
| BR-06 Monochrome Light | `halqa_logo_light.svg` | 320×342 |
| BR-07 App Icon | `halqa_app_icon.svg` | 320×342 |
| BR-08 Splash Logo | `halqa_splash_logo.svg` | 380×324 |

- كل frame هو «بطاقة عرض» فيها الشعار مع نص توضيحي. عند التصدير يجب تصدير **عقدة الشعار نفسها** وليس الـ frame كاملاً.
- رمز الشعار يتكرر داخل الـ headers (24×24 داخل صندوق 40×40 بتدرّج، في 14 شاشة)، وكذلك «شعار حلقة» 26×26 (Registration Success، ST-STUDENTS-01، ST-DISCOVER-01). هذا نفس `halqa_symbol`.

### 4.2 صور raster (IMAGE fills)

| الصورة | Frame | الحجم | ملاحظة |
|---|---|---|---|
| «طالبان سعوديان يتبادلان المعرفة…» | 01 (ST-01A) | 348×192 | illustration للـ onboarding |
| «طالبتان سعوديتان تتبادلان…» | 02 (ST-01B) | 348×192 | illustration للـ onboarding |
| «طالبان سعوديان يتعلمان معاً بأمان…» | 03 (ST-01C) | 348×192 | illustration للـ onboarding |
| صورة «ريم الشهري» | ST-58، ST-10، 38 | 36–96 | صورة تجريبية لطالبة (بيانات وهمية) |
| صورة «سارة العتيبي» | ST-SENT-REQUESTS-01، ST-EXCHANGE-LIST-01، ST-STUDENTS-01، 38 | 48 | صورة تجريبية |

اقتراح: صور الـ avatars بيانات وهمية، ولا تُضاف كـ assets للتطبيق (تأتي من البيانات). ممكن إضافتها لمجلد mock فقط إن أردت.

---

## 5. Icons

**النتيجة الأساسية:** يحتوي التصميم على **269 موضع أيقونة**، وكلها **vectors عادية بدون أسماء**. لا يوجد icon font ولا أسماء Material Symbols داخل الملف. كذلك 492 vector فيها vector network تالف (أثر الاستيراد من HTML)، ومع ذلك تصدير SVG نجح لـ 265 من 269 (وفشل 4).

- ملف md وframe المواصفات يذكران أن الأيقونات من **Material Symbols Outlined**، والشكل البصري يطابق ذلك (أيقونات outlined وأخرى filled).
- **الأحجام المستخدمة:** 14، 16، 18 (nav وزر الرجوع)، 20، 24، 32.

### 5.1 ما تم التحقق منه بصرياً (من screenshot شاشة ST-10 «حسابي»)

| الموضع | يشبه (Material Symbols) | Flutter المقابل التقريبي |
|---|---|---|
| Nav: الرئيسية | `home` | `Icons.home_outlined` |
| Nav: مهاراتي | `psychology` | `Icons.psychology_outlined` |
| Nav: التطابقات (الدائرة الوسطى) | `auto_awesome` | `Icons.auto_awesome` |
| Nav: إنجازاتي | `emoji_events` | `Icons.emoji_events_outlined` |
| Nav: حسابي | `person` (filled عند النشاط) | `Icons.person` |
| Header: الإشعارات | `notifications` (filled) | `Icons.notifications` |
| شارة التوثيق بجانب الاسم | `verified` | `Icons.verified` |
| صف: إكمال الملف والأوقات | `schedule` (filled) | `Icons.schedule` |
| صف: طلبات التبادل | `swap_horiz` / `sync_alt` | — غير مؤكد |
| صف: جلسات التعلم | `event_note` / `calendar_month` | — غير مؤكد |
| صف: الإعدادات | `settings` (filled) | `Icons.settings` |
| صف: المساعدة والأمان | `support_agent` | `Icons.support_agent` |
| سهم الصفوف | `arrow_back` (ينعكس مع RTL) | `Icons.arrow_forward` (يتبع الاتجاه تلقائياً) |

هذه مطابقة **بصرية** وليست أسماء مكتوبة في الملف.

### 5.2 ما لم يُتحقق منه بعد
باقي الأيقونات (حوالي 25–35 أيقونة مختلفة تقريباً في الـ onboarding والدخول والاستعادة والطلبات والاكتشاف والإعدادات) لم أستطع تصويرها لأن حد Figma MCP انتهى. أسماء الطبقات تساعد في تحديد الدور فقط (مثل «Button - إظهار أو إخفاء كلمة المرور» ← `visibility`، و«Field: Username» ← `person`، و«Password» ← `lock`)، لكني لم أعتمدها كأسماء نهائية.

**القرار المطلوب:** استخدام Material Icons المدمجة في Flutter (بالأسماء أعلاه)، أو تصدير الـ 269 SVG من Figma كـ custom icons. التصدير يحتاج استدعاءات Figma كثيرة، والحد الحالي متوقف.

---

## 6. Repeated components (المقترح تحت `lib/shared/widgets`)

| المكوّن في التصميم | المواصفات | اسم الـ widget المقترح |
|---|---|---|
| Primary button | 44h، r16، تدرّج `#3B1E78→#006A68`، نص أبيض IBM SemiBold 14، أيقونة 16 اختيارية، shadowMd | `app_primary_button.dart` (`AppPrimaryButton`) |
| Solid small button | 32–34h، r16، `#3B1E78` (قبول) | `app_small_button.dart` |
| Outline danger button | 34h، r16، border `#BA1A1A` (رفض) | ضمن `AppSmallButton` (variant) |
| Soft button | 34h، r16، `#F6EDFF` + border `#E7E0EF` | ضمن `AppSmallButton` (variant) |
| Text link | IBM/Cairo SemiBold 12، `#3B1E78` أو `#006A68` | (`TextButton` من الثيم) |
| Icon circle button | 36–40، دائري، `#F6EDFF` أو أبيض + border، مع نقطة إشعار حمراء 8 | `app_icon_circle_button.dart` |
| Text field | 48h، r12، أبيض، border 1 `#CBC4D3`، أيقونة start 16، label فوقه IBM SemiBold 12 | `app_text_field.dart` |
| Password field | Text field + زر إظهار/إخفاء 36 | ضمن `AppTextField` (`obscure`) |
| Search / soft field | 36h، r16، `#F6EDFF` | `app_search_field.dart` |
| Card | أبيض، r24، border `#E7E0EF`، padding 16، shadowMd | `app_card.dart` |
| Gradient banner | r24، تدرّج، padding 24/12، نص أبيض | `app_gradient_card.dart` |
| Chip / badge | pill، padding 8×4، IBM SemiBold 12؛ variants: teal soft، purple soft، success، warning، error | `app_status_chip.dart` |
| Segmented tabs | حاوية r24 `#F6EDFF` + border، تبويب r16، النشط `#3B1E78` بنص أبيض | `app_segmented_tabs.dart` |
| App header | 65h، أبيض، border سفلي `#E7E0EF`؛ variants: شعار+اسم، رجوع+عنوان، عنوان+بحث | `app_top_bar.dart` |
| Logo badge | 40، r16، تدرّج، رمز 24 | `app_logo_badge.dart` |
| Bottom nav | 65h، أبيض، border علوي، shadowLg، 5 عناصر، العنصر الأوسط دائرة 48 بتدرّج مرفوعة | `app_bottom_nav.dart` |
| Avatar | دائري + حلقة 2px `#006A68`، بديل: حرف Cairo Bold على `#F6EDFF` | `app_avatar.dart` |
| Consent checkbox card | r24، خلفية soft 60% + border 20%، checkbox 16 | `app_consent_card.dart` (يخص onboarding/auth، وقد لا يحتاج shared) |
| Toggle | 18h، `#006A68` | (`Switch` من الثيم) |
| OTP boxes | Source Code Pro SemiBold 18 | `app_otp_field.dart` |
| Onboarding page dots | 14h | `app_page_dots.dart` |
| Section header | عنوان Cairo Bold 18 + وصف + رابط «عرض الكل» | `app_section_header.dart` |
| Menu row (حسابي) | بطاقة r24، أيقونة في مربع soft 36، نص Cairo SemiBold 16، سهم | `app_menu_tile.dart` |

**غير موجود في التصميم:**
- حالات الحقل focused / error / disabled: يوجد فقط الحالة الافتراضية.
- bottom sheets، dialogs، empty states، snackbars/toasts: غير موجودة.

---

## 7. Inconsistencies & notes

1. **ألوان الهوية متعارضة:** إرشادات الشعار تقول teal `#00706B` وturquoise `#12B5B0`، بينما الشاشات وملف md يستخدمان `#006A68` و`#0FB5B3`. يوجد كذلك 3 نسخ مختلفة للتدرّج (القسم 1.2).
2. **`primary` في md (`#250060`) غير مستخدم إطلاقاً.** الفعلي هو `#3B1E78` (طُبّق بالفعل في `app_colors.dart`).
3. **`#6B7280`** لون رمادي خارج النظام في 6 شاشات (checkbox وradio ورمز الدولة).
4. **عنوان الـ header:** 20/25 في 6 شاشات مقابل 20/28 في غيرها.
5. **شاشة البداية:** 36/45 بدل 36/44، وفيها النص الوحيد بـ letterSpacing 0.4.
6. **IBM Plex Bold** مستخدم (17 مرة) ولا يذكره md.
7. **Cairo SemiBold 12 و14** مستخدمان بكثرة (107 مرة) ولا يذكرهما md.
8. **الظل في md (navy) ≠ الظلال المستخدمة** (Tailwind سوداء).
9. **لا Components إطلاقاً:** كل تكرار منسوخ يدوياً، فقد تختلف النسخ قليلاً بين الشاشات.
10. **أسماء الـ frames:**
    - ترقيم ناقص: 06–08، 16، 24–26.
    - `SH-LEGAL-01` غير موجود.
    - «Registration Success» بلا رقم وبالإنجليزية.
    - ترتيب «17 — ST-04» يأتي بعد 23 في اللوحة.
11. **frame «Html → Body»** (21:5936): اسم غير مقصود. محتواه: رجوع إلى «حسابي»، و«Tablist - تصنيف الجلسات»، وbottom nav. يبدو أنه **شاشة «جلسات التعلم»** المستوردة من HTML بدون تسمية ولا رقم شاشة. أعتبرها غير مكتملة حتى تؤكد.
12. **وصف الـ bottom nav في md** (الذكاء، الجدول، تقدمي) يخالف التصميم. **تم حسمه:** الرئيسية، مهاراتي، التطابقات، إنجازاتي، حسابي.
13. **«max 4 students» في md** يخالف القاعدة. **تم حسمه:** 2 فقط.
14. **vectors تالفة:** 492 vector بـ vector network تالف، و4 أيقونات فشل تصديرها SVG (أثر الاستيراد).

---

## 8. Dark mode

**لا يوجد أي شيء عن الوضع الداكن في Figma:**
- لا شاشات داكنة.
- لا variables ولا modes.
- لا ألوان داكنة.

الإشارات الوحيدة لكلمة «داكن» هي:
- شعار «Monochrome Dark» (BR-05).
- نسخة الشعار البيضاء «للخلفيات الداكنة» (BR-06).

هذه نسخ شعار وليست theme. **لم أقترح أي لون داكن.**

---

## 9. قرارات مطلوبة منك قبل Phase 2

1. **Teal / Turquoise:**
   - (أ) `#006A68` و`#0FB5B3` كما في الشاشات، وهو المطبّق حالياً.
   - (ب) `#00706B` و`#12B5B0` كما في إرشادات الشعار.
   - التدرّج الثلاثي للشعار يبقى كما هو داخل ملفات SVG في الحالتين.
2. **`#6B7280`:** إبقاؤه كلون مستقل، أو استبداله بـ `#7A7582` (outline)؟
3. **الخطوط الناقصة:**
   - IBM Plex Bold موجود في zip عندك، فهل أضيفه؟
   - Source Code Pro: تنزّله أنت، أم نستخدم IBM Plex مع `tabularFigures`؟
4. **الأيقونات:** Material Icons المدمجة في Flutter (لا حزمة جديدة)، أم تصدير SVG من Figma لكل أيقونة؟
5. **حد Figma MCP:** تصدير الشعارات والصور في Phase 2 يحتاج استدعاءات Figma، والحد متوقف حالياً.
   - البديل: تصدّر أنت من Figma يدوياً (Export → SVG للشعارات، وPNG للصور الثلاث) وتضعها في مجلد، وأنا أضيفها وأربطها.
6. **الصور التجريبية للـ avatars:** تُستبعد من assets؟ (اقتراحي: نعم).
7. **frame «Html → Body»:** هل هي شاشة «جلسات التعلم»؟

---

## 10. القرارات المعتمدة (بعد Phase 1)

| # | القرار | السبب |
|---|---|---|
| 1 | Teal/Turquoise = `#006A68` و`#0FB5B3` | هما المستخدمان في كل الشاشات. ألوان الشعار (`#12B5B0`) تبقى داخل ملفات الشعار فقط. |
| 2 | `#6B7280` لا يُضاف، ويُستخدم بدله `outline` (`#7A7582`) | لون خارج نظام التصميم، والفرق بصرياً بسيط. |
| 3 | أُضيف IBM Plex Sans Arabic Bold 700 | مستخدم 17 مرة، وملفه من نفس مصدر الخطوط. |
| 4 | Source Code Pro لا يُضاف، والأرقام بـ IBM Plex مع `tabularFigures` | يكفي لعرض الأرقام بعرض ثابت دون خط ثالث. |
| 5 | الأيقونات من Material Icons المدمجة | لا حزمة جديدة، والشكل يطابق Material Symbols. |
| 6 | صور الـ avatars التجريبية لا تدخل assets | بيانات تجريبية، والصور الحقيقية ستأتي من المستخدمين. |
| 7 | displayLarge = 36/45، وtitleSmall = Cairo SemiBold 14/20 | قيم Figma هي المرجع عند الاختلاف مع md. |
| 8 | معرّف التطبيق `com.halqa.app` (Android وiOS) | `com.example` مرفوض في المتاجر. |
| 9 | الرماديات محايدة: `onSurfaceVariant` ‎#4A4A4A‎ (بدل ‎#494551‎)، `outline` ‎#757575‎ (بدل ‎#7A7582‎)، `outlineVariant` ‎#C8C8C8‎ (بدل ‎#CBC4D3‎)، `surfaceContainerHigh` ‎#E5E5E5‎ (بدل ‎#E7E0EF‎) | درجات Figma مشتقة من البنفسجي فظهرت وردية. الخلفيات البنفسجية الفاتحة (purpleSoft وsurfaceContainer) باقية كما هي. |
| 10 | لافندر أبرد بلا ميل للوردي: `purpleSoft` و`surfaceContainerLow` ‎#EFEEFB‎ (بدل ‎#F6EDFF‎)، `surfaceContainer` ‎#E3E0F8‎ (بدل ‎#E9DDFF‎)، `surfaceContainerHighest` ‎#CCC6F0‎ (بدل ‎#D0BCFF‎) | قيم Figma ظهرت وردية على شاشات الجوال. الأحمر والأخضر متساويان تقريباً والأزرق أعلى، فيبقى اللون بنفسجياً هادئاً. |
| — | frame «Html → Body» | لم يُحسم بعد، يُراجع عند الوصول لشاشة الجلسات. |
