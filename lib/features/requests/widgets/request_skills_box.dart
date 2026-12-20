import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';
import '../model/exchange_request_item_model.dart';

/// مربع المهارتين: ما يتعلمه الطالب وما يعلّمه، بصياغة حسب اتجاه الطلب.
class RequestSkillsBox extends StatelessWidget {
  const RequestSkillsBox({
    super.key,
    required this.request,
    required this.gender,
  });

  final ExchangeRequestItemModel request;
  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final g = gender.name;
    // في الوارد يبدأ الزميل (المرسل) بتعليم الطالب، وفي المرسل العكس.
    final (first, second) = request.isIncoming
        ? (
            (l10n.requestPeerTeachesYou(g), request.myLearnSkill),
            (l10n.requestPeerWantsToLearn(g), request.myTeachSkill),
          )
        : (
            (l10n.requestITeachPeer(g), request.myTeachSkill),
            (l10n.requestILearnFromPeer(g), request.myLearnSkill),
          );
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: context.extraColors.purpleSoft,
        borderRadius: AppRadius.buttonAll,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.lg,
        children: [
          Expanded(child: _SkillColumn(first.$1, first.$2, colors.primary)),
          Expanded(child: _SkillColumn(second.$1, second.$2, colors.secondary)),
        ],
      ),
    );
  }
}

class _SkillColumn extends StatelessWidget {
  const _SkillColumn(this.label, this.skill, this.labelColor);

  final String label;
  final String skill;
  final Color labelColor;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.xs,
      children: [
        Text(label, style: text.bodyMedium?.copyWith(color: labelColor)),
        Text(
          skill,
          style: text.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
