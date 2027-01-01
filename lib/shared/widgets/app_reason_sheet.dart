import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_breakpoints.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/l10n_extension.dart';
import '../../features/sessions/model/chat_contact_filter.dart';

/// لوحة سفلية لاختيار سبب إجباري (رفض طلب، إلغاء جلسة): أسباب جاهزة، و[other]
/// يُظهر حقلاً إلزامياً. ترجع السبب والنص، أو null إن أُغلقت.
Future<(T, String?)?> showAppReasonSheet<T extends Enum>(
  BuildContext context, {
  required String title,
  required String subtitle,
  required List<T> reasons,
  required String Function(T reason) labelOf,
  required T other,
  required String noteHint,
  required int maxNoteLength,
  required String confirmLabel,
}) => showModalBottomSheet<(T, String?)>(
  context: context,
  // فوق شريط التنقل السفلي، حتى لا يغطي زر التأكيد.
  useRootNavigator: true,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => _ReasonSheet<T>(
    title: title,
    subtitle: subtitle,
    reasons: reasons,
    labelOf: labelOf,
    other: other,
    noteHint: noteHint,
    maxNoteLength: maxNoteLength,
    confirmLabel: confirmLabel,
  ),
);

class _ReasonSheet<T extends Enum> extends StatefulWidget {
  const _ReasonSheet({
    required this.title,
    required this.subtitle,
    required this.reasons,
    required this.labelOf,
    required this.other,
    required this.noteHint,
    required this.maxNoteLength,
    required this.confirmLabel,
  });

  final String title;
  final String subtitle;
  final List<T> reasons;
  final String Function(T reason) labelOf;
  final T other;
  final String noteHint;
  final int maxNoteLength;
  final String confirmLabel;

  @override
  State<_ReasonSheet<T>> createState() => _ReasonSheetState<T>();
}

class _ReasonSheetState<T extends Enum> extends State<_ReasonSheet<T>> {
  // اختيار مؤقت داخل اللوحة فقط؛ لا يصل للـ Cubit إلا بعد التأكيد.
  T? _reason;
  final _note = TextEditingController();

  // النص يقرؤه الزميل، فلا رقم جوال ولا رابط ولا بريد فيه.
  bool get _noteHasContact => ChatContactFilter.hasContactInfo(_note.text);

  bool get _isValid =>
      _reason != null &&
      (_reason != widget.other ||
          (_note.text.trim().isNotEmpty && !_noteHasContact));

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final margin = context.pageMargin;
    return SafeArea(
      child: SingleChildScrollView(
        // يرتفع المحتوى فوق لوحة المفاتيح عند كتابة السبب.
        padding: EdgeInsetsDirectional.fromSTEB(
          margin,
          0,
          margin,
          AppSpacing.xl + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            Text(
              widget.title,
              style: text.titleLarge?.copyWith(color: colors.onSurface),
            ),
            Text(
              widget.subtitle,
              style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
            RadioGroup<T>(
              groupValue: _reason,
              onChanged: (value) => setState(() => _reason = value),
              child: Column(
                children: [
                  for (final reason in widget.reasons)
                    RadioListTile<T>(
                      value: reason,
                      contentPadding: EdgeInsets.zero,
                      title: Text(widget.labelOf(reason)),
                    ),
                ],
              ),
            ),
            if (_reason == widget.other)
              TextField(
                controller: _note,
                autofocus: true,
                minLines: 2,
                maxLines: 4,
                maxLength: widget.maxNoteLength,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: widget.noteHint,
                  errorText: _noteHasContact
                      ? context.l10n.contactInfoFieldError
                      : null,
                ),
              ),
            FilledButton(
              onPressed: _isValid
                  ? () => Navigator.of(context).pop((_reason!, _note.text))
                  : null,
              style: FilledButton.styleFrom(
                backgroundColor: colors.error,
                foregroundColor: colors.onError,
              ),
              child: Text(widget.confirmLabel, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }
}
