import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_radius.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

/// خانات رمز التحقق. حقل واحد مخفي خلف الخانات يستقبل الكتابة،
/// فيعمل اللصق والملء التلقائي من رسائل الجوال.
/// الأرقام من اليسار لليمين دائماً، حتى في الواجهة العربية.
class AppOtpField extends StatefulWidget {
  const AppOtpField({
    super.key,
    required this.controller,
    this.length = 6,
    this.onCompleted,
    this.hasError = false,
  });

  final TextEditingController controller;
  final int length;
  final ValueChanged<String>? onCompleted;
  final bool hasError;

  @override
  State<AppOtpField> createState() => _AppOtpFieldState();
}

class _AppOtpFieldState extends State<AppOtpField> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChanged);
    _focus.addListener(_rebuild);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChanged);
    _focus.dispose();
    super.dispose();
  }

  void _rebuild() => setState(() {});

  void _onChanged() {
    setState(() {});
    final code = widget.controller.text;
    if (code.length == widget.length) widget.onCompleted?.call(code);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final code = widget.controller.text;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.sm,
              children: [
                for (var i = 0; i < widget.length; i++)
                  Expanded(child: _box(colors, code, i)),
              ],
            ),
          ),
          // الحقل الحقيقي شفاف فوق الخانات، فالضغط على أي خانة يفتح لوحة المفاتيح.
          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: widget.controller,
                focusNode: _focus,
                keyboardType: TextInputType.number,
                autofillHints: const [AutofillHints.oneTimeCode],
                maxLength: widget.length,
                showCursor: false,
                enableInteractiveSelection: false,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  counterText: '',
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  filled: false,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _box(ColorScheme colors, String code, int i) {
    final isCurrent =
        _focus.hasFocus && i == code.length.clamp(0, widget.length - 1);
    final borderColor = widget.hasError
        ? colors.error
        : isCurrent
        ? colors.primary
        : colors.outlineVariant;
    return Container(
      constraints: const BoxConstraints(minHeight: AppSizes.inputHeight),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: AppRadius.inputAll,
        border: Border.all(color: borderColor, width: isCurrent ? 2 : 1),
      ),
      child: Text(
        i < code.length ? code[i] : '',
        style: AppTextStyles.monoOtp.copyWith(color: colors.onSurface),
      ),
    );
  }
}
