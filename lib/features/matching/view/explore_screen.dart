import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../skills/data/skills_catalog_repository.dart';
import '../data/matching_repository.dart';
import '../viewmodel/explore_cubit.dart';
import '../widgets/explore_content.dart';
import '../widgets/explore_header.dart';

/// تبويب التطابقات: اكتشاف الطلاب المناسبين ومجالات المهارات.
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ExploreCubit(
        context.read<MatchingRepository>(),
        context.read<SkillsCatalogRepository>(),
      )..load(),
      child: const _ExploreView(),
    );
  }
}

class _ExploreView extends StatelessWidget {
  const _ExploreView();

  // TODO(explore): التصفية وصفحات المجالات لم تُبنَ.
  void _comingSoon(BuildContext context) =>
      showAppSnackBar(context, context.l10n.comingSoon);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ExploreCubit>();
    final state = context.watch<ExploreCubit>().state;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // الرأس يتمرر مع المحتوى حتى يبقى للقائمة مكان في الشاشات القصيرة.
          SliverToBoxAdapter(
            child: ExploreHeader(
              tab: state.tab,
              onTabChanged: cubit.selectTab,
              onSearch: cubit.search,
              onFilter: () => _comingSoon(context),
            ),
          ),
          switch (state.status) {
            LoadStatus.success => ExploreContent(
              state: state,
              onSelectStudent: cubit.selectStudent,
              onViewProfile: (id) {
                cubit.selectStudent(id);
                context.push(AppRoutes.studentProfile(id));
              },
              onRequestExchange: (id) {
                cubit.selectStudent(id);
                context.push(AppRoutes.exchangeRequest(id));
              },
              onComingSoon: () => _comingSoon(context),
            ),
            LoadStatus.failure => SliverFillRemaining(
              hasScrollBody: false,
              child: AppErrorView(onRetry: cubit.load),
            ),
            LoadStatus.loading => const SliverFillRemaining(
              hasScrollBody: false,
              child: AppLoadingView(),
            ),
          },
        ],
      ),
    );
  }
}
