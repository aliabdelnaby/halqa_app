import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_refresh_view.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../../auth/model/registration_model.dart';
import '../../profile/viewmodel/account_cubit.dart';
import '../data/achievements_repository.dart';
import '../viewmodel/achievements_cubit.dart';
import '../viewmodel/achievements_state.dart';
import '../widgets/badges_points_content.dart';

/// «الأوسمة وسجل النقاط»: تبويبان، ويُفتح على السجل من كبسولة النقاط.
class BadgesPointsScreen extends StatefulWidget {
  const BadgesPointsScreen({super.key, this.initialPoints = false});

  final bool initialPoints;

  @override
  State<BadgesPointsScreen> createState() => _BadgesPointsScreenState();
}

class _BadgesPointsScreenState extends State<BadgesPointsScreen> {
  late bool _showPoints = widget.initialPoints;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AchievementsCubit(context.read<AchievementsRepository>())..load(),
      child: BlocBuilder<AchievementsCubit, AchievementsState>(
        builder: (context, state) {
          final gender =
              context.select((AccountCubit c) => c.state.account?.gender) ??
              StudentGender.male;
          final points = state.achievements?.totalPoints;
          return Scaffold(
            body: Column(
              children: [
                AppTopBar(
                  title: context.l10n.badgesPageTitle,
                  onBack: () => context.pop(),
                  trailing: points == null
                      ? null
                      : AppStatusChip(
                          label: context.l10n.pointsChip(points),
                          tone: AppChipTone.teal,
                        ),
                ),

                Expanded(
                  child: AppRefreshView(
                    onRefresh: () =>
                        context.read<AchievementsCubit>().load(quiet: true),
                    child: BadgesPointsContent(
                      state: state,
                      gender: gender,
                      showPoints: _showPoints,
                      onTabChanged: (v) => setState(() => _showPoints = v),
                      onRetry: context.read<AchievementsCubit>().load,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
