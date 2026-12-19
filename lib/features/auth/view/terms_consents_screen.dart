import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_flow_scaffold.dart';
import '../../../shared/widgets/app_gradient_info_card.dart';
import '../../../shared/widgets/app_note_card.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../../shared/widgets/app_section_title.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../data/auth_repository.dart';
import '../model/legal_document.dart';
import '../viewmodel/auth_request_status.dart';
import '../viewmodel/consents_cubit.dart';
import '../viewmodel/consents_state.dart';
import '../widgets/consents_card.dart';
import '../widgets/legal_document_card.dart';

/// الشروط والموافقات: آخر خطوة في التسجيل. الوثائق الأربع للقراءة،
/// ومربعا الموافقة إلزاميان قبل المتابعة.
class TermsConsentsScreen extends StatelessWidget {
  const TermsConsentsScreen({super.key});

  void _onStatus(BuildContext context, ConsentsState state) {
    switch (state.status) {
      // نستبدل المسار كله: التسجيل انتهى ولا رجوع لخطواته.
      case AuthRequestStatus.success:
        context.go(AppRoutes.registerSuccess);
      case AuthRequestStatus.failure || AuthRequestStatus.invalid:
        showAppSnackBar(context, context.l10n.genericError);
      case AuthRequestStatus.idle || AuthRequestStatus.submitting:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (context) => ConsentsCubit(context.read<AuthRepository>()),
      child: BlocListener<ConsentsCubit, ConsentsState>(
        listenWhen: (a, b) => a.status != b.status,
        listener: _onStatus,
        child: AppFlowScaffold(
          title: l10n.consentsScreenTitle,
          onBack: () => context.canPop()
              ? context.pop()
              : context.go(AppRoutes.registerProfile),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.lg,
            children: [
              AppGradientInfoCard(
                icon: Icons.gavel,
                title: l10n.consentsScreenTitle,
                body: l10n.consentsHeroBody,
              ),
              AppNoteCard(icon: Icons.school, text: l10n.consentsAboutNote),
              AppSectionTitle(text: l10n.legalDocumentsTitle),
              for (final document in LegalDocument.values)
                LegalDocumentCard(
                  document: document,
                  onRead: () => context.push(AppRoutes.legalDocument(document)),
                ),
              const ConsentsCard(),
              const _AcceptButton(),
            ],
          ),
        ),
      ),
    );
  }
}

/// زر «أوافق وأتابع»: معطّل حتى يُحدَّد المربعان.
class _AcceptButton extends StatelessWidget {
  const _AcceptButton();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ConsentsCubit>();
    final state = context.watch<ConsentsCubit>().state;
    return AppPrimaryButton(
      label: context.l10n.consentsAccept,
      trailingIcon: Icons.arrow_forward,
      isLoading: state.isSubmitting,
      onPressed: state.canSubmit ? cubit.submit : null,
    );
  }
}
