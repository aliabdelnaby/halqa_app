import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';
import '../model/exchange_request_model.dart';
import 'request_section_card.dart';

/// أهداف الجلسة (إلزامية): من حقل إلى [ExchangeRequestModel.maxGoals] حقول،
/// يكتب فيها المرسل ما سيتناوله الطرفان حتى يستعدا للجلسة.
class ExchangeGoalsCard extends StatefulWidget {
  const ExchangeGoalsCard({
    super.key,
    required this.gender,
    required this.contactIndexes,
    required this.onChanged,
  });

  final StudentGender gender;

  /// ترتيب الحقول التي فيها رقم جوال أو رابط أو بريد.
  final Set<int> contactIndexes;

  /// نصوص الحقول كلها بترتيبها بعد كل تعديل أو إضافة أو حذف.
  final ValueChanged<List<String>> onChanged;

  @override
  State<ExchangeGoalsCard> createState() => _ExchangeGoalsCardState();
}

class _ExchangeGoalsCardState extends State<ExchangeGoalsCard> {
  // الحقول تُحذف من الوسط، فلكل حقل متحكّمه ومفتاحه الثابت.
  final _controllers = [TextEditingController()];

  void _report() => widget.onChanged([for (final c in _controllers) c.text]);

  void _add() {
    setState(() => _controllers.add(TextEditingController()));
    _report();
  }

  void _remove(TextEditingController controller) {
    setState(() => _controllers.remove(controller));
    controller.dispose();
    _report();
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final g = widget.gender.name;
    return RequestSectionCard(
      title: l10n.exchangeGoalsTitle,
      subtitle: l10n.exchangeGoalsSubtitle(g),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.sm,
        children: [
          for (final (i, c) in _controllers.indexed)
            _GoalField(
              key: ObjectKey(c),
              controller: c,
              hint: l10n.exchangeGoalHint(i + 1),
              errorText: widget.contactIndexes.contains(i)
                  ? l10n.contactInfoFieldError
                  : null,
              onChanged: (_) => _report(),
              onRemove: _controllers.length > 1 ? () => _remove(c) : null,
            ),
          if (_controllers.length < ExchangeRequestModel.maxGoals)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: _add,
                icon: const Icon(Icons.add),
                label: Text(l10n.exchangeGoalAdd),
              ),
            ),
        ],
      ),
    );
  }
}

class _GoalField extends StatelessWidget {
  const _GoalField({
    super.key,
    required this.controller,
    required this.hint,
    required this.errorText,
    required this.onChanged,
    required this.onRemove,
  });

  final TextEditingController controller;
  final String hint;
  final String? errorText;
  final ValueChanged<String> onChanged;

  /// يختفي زر الحذف حين يبقى حقل واحد.
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final border = OutlineInputBorder(
      borderRadius: AppRadius.cardAll,
      borderSide: BorderSide(color: colors.outlineVariant),
    );
    return TextField(
      controller: controller,
      onChanged: onChanged,
      maxLength: ExchangeRequestModel.maxGoalLength,
      textInputAction: TextInputAction.next,
      style: Theme.of(context).textTheme.bodyMedium
          ?.copyWith(color: colors.onSurface),
      decoration: InputDecoration(
        hintText: hint,
        counterText: '',
        errorText: errorText,
        errorMaxLines: 2,
        fillColor: context.extraColors.purpleSoft,
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: BorderSide(color: colors.primary),
        ),
        suffixIcon: onRemove == null
            ? null
            : IconButton(
                onPressed: onRemove,
                tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
                icon: Icon(Icons.close, color: colors.onSurfaceVariant),
              ),
      ),
    );
  }
}
