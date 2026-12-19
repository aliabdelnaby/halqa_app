import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_field_tag.dart';
import '../../../shared/widgets/app_labeled_text_field.dart';

/// حقل تاريخ الميلاد: يُختار من التقويم لا بالكتابة، وبجانبه وسم السرية.
class BirthDateField extends StatefulWidget {
  const BirthDateField({
    super.key,
    required this.value,
    required this.onChanged,
    this.enabled = true,
  });

  // مدى التقويم: يغطي أعمار طلاب المدارس بهامش واسع، دون تحقق من العمر هنا.
  static const int _maxAgeYears = 25;
  static const int _initialAgeYears = 12;

  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  final bool enabled;

  @override
  State<BirthDateField> createState() => _BirthDateFieldState();
}

class _BirthDateFieldState extends State<BirthDateField> {
  final _text = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncText();
  }

  @override
  void didUpdateWidget(BirthDateField old) {
    super.didUpdateWidget(old);
    _syncText();
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  // النص يتبع القيمة ولغة الواجهة، فيتحدث عند تغيّر أيّ منهما.
  // بعد انتهاء الإطار: تغيير النص أثناء البناء يعيد بناء النموذج فيفشل.
  void _syncText() {
    final date = widget.value;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final formatted = date == null ? '' : DateFormat.yMd(locale).format(date);
    if (_text.text == formatted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _text.text = formatted;
    });
  }

  Future<void> _pick() async {
    final now = DateUtils.dateOnly(DateTime.now());
    DateTime yearsAgo(int years) =>
        DateTime(now.year - years, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: widget.value ?? yearsAgo(BirthDateField._initialAgeYears),
      firstDate: yearsAgo(BirthDateField._maxAgeYears),
      lastDate: now,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
    );
    if (picked != null) widget.onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppLabeledTextField(
      label: l10n.birthDateLabel,
      labelTrailing: AppFieldTag(
        text: l10n.birthDatePrivacyTag,
        isPrivacy: true,
      ),
      hint: l10n.birthDateHint,
      controller: _text,
      enabled: widget.enabled,
      readOnly: true,
      onTap: _pick,
      suffix: Icon(
        Icons.calendar_today_outlined,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
      validator: (_) => widget.value == null ? l10n.birthDateRequired : null,
    );
  }
}
