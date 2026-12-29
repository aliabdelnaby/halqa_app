import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';

/// ما يختاره الطالب بعد إرسال الطلب.
enum RequestSentAction { viewRequests, done }

/// «تم إرسال طلب التبادل» بملخص المهارتين والموعد، وزر «عرض طلباتي
/// المرسلة». إغلاقه بالخارج أو بزر الرجوع يُعد «حسنًا».
Future<RequestSentAction> showRequestSentDialog(
  BuildContext context, {
  required StudentGender gender,
  required String peerUsername,
  required String teachSkill,
  required String learnSkill,
  required DateTime startsAt,
}) async {
  final action = await showDialog<RequestSentAction>(
    context: context,
    builder: (context) {
      final l10n = context.l10n;
      final colors = Theme.of(context).colorScheme;
      final extra = context.extraColors;
      final text = Theme.of(context).textTheme;
      Widget line(IconData icon, String value) => Row(
        spacing: AppSpacing.sm,
        children: [
          Icon(icon, size: AppSizes.iconSm, color: colors.secondary),
          Expanded(
            child: Text(
              value,
              style: text.bodyMedium?.copyWith(color: colors.onSurface),
            ),
          ),
        ],
      );
      return Dialog(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.lg,
            children: [
              Center(
                child: Container(
                  width: AppSizes.iconButton,
                  height: AppSizes.iconButton,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: extra.successContainer,
                  ),
                  child: Icon(
                    Icons.check_circle,
                    size: AppSizes.iconMd,
                    color: extra.success,
                  ),
                ),
              ),
              Text(
                l10n.exchangeRequestSent,
                textAlign: TextAlign.center,
                style: text.titleLarge?.copyWith(color: colors.onSurface),
              ),
              Text(
                l10n.requestSentBody(gender.name, '@$peerUsername'),
                textAlign: TextAlign.center,
                style: text.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: extra.purpleSoft,
                  borderRadius: AppRadius.inputAll,
                ),
                child: Column(
                  spacing: AppSpacing.sm,
                  children: [
                    line(
                      Icons.swap_horiz,
                      l10n.requestSentSkills(teachSkill, learnSkill),
                    ),
                    line(
                      Icons.event,
                      l10n.requestSentWhen(
                        context.weekday(startsAt),
                        context.dayMonth(startsAt),
                        context.timeOfDay(startsAt),
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton(
                onPressed: () =>
                    Navigator.pop(context, RequestSentAction.viewRequests),
                child: Text(
                  l10n.requestSentViewRequests,
                  textAlign: TextAlign.center,
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, RequestSentAction.done),
                child: Text(l10n.requestSentDone, textAlign: TextAlign.center),
              ),
            ],
          ),
        ),
      );
    },
  );
  return action ?? RequestSentAction.done;
}
