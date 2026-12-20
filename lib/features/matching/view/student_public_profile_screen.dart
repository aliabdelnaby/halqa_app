import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_gradient_logo_mark.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../../auth/model/registration_model.dart';
import '../../profile/viewmodel/account_cubit.dart';
import '../data/matching_repository.dart';
import '../viewmodel/public_profile_cubit.dart';
import '../widgets/public_profile_content.dart';

/// الملف الشخصي العام لطالب، يُفتح من «عرض الملف» في الاكتشاف.
class StudentPublicProfileScreen extends StatelessWidget {
  const StudentPublicProfileScreen({super.key, required this.studentId});

  final String studentId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          PublicProfileCubit(context.read<MatchingRepository>(), studentId)
            ..load(),
      child: const _StudentProfileView(),
    );
  }
}

class _StudentProfileView extends StatelessWidget {
  const _StudentProfileView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<PublicProfileCubit>().state;
    // الحساب محمّل فوق التبويبات؛ قبل وصوله نصوغ بالمذكر.
    final gender =
        context.select((AccountCubit c) => c.state.account?.gender) ??
        StudentGender.male;
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(
            title: l10n.studentProfileTitle,
            centerTitle: false,
            onBack: () => context.canPop()
                ? context.pop()
                : context.go(AppRoutes.matches),
            trailing: const AppGradientLogoMark(),
          ),
          Expanded(
            child: switch (state.profile) {
              _ when state.status == LoadStatus.failure => AppErrorView(
                onRetry: context.read<PublicProfileCubit>().load,
              ),
              final profile? when state.status == LoadStatus.success =>
                PublicProfileContent(
                  profile: profile,
                  viewerGender: gender,
                  // TODO(requests): صفحة إرسال طلب التبادل هي الخطوة التالية.
                  onRequestExchange: () =>
                      showAppSnackBar(context, l10n.comingSoon),
                ),
              _ => const AppLoadingView(),
            },
          ),
        ],
      ),
    );
  }
}
