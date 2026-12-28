import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../auth/model/legal_document.dart';
import '../../moderation/view/open_help.dart';
import '../../profile/model/student_account_model.dart';
import '../../profile/view/open_profile_edit.dart';
import '../viewmodel/account_settings_cubit.dart';
import 'account_data_card.dart';
import 'legal_documents_sheet.dart';
import 'notification_settings_card.dart';
import 'privacy_settings_card.dart';
import 'settings_links.dart';
import 'settings_profile_card.dart';
import 'sign_out_button.dart';
import 'verified_contact_card.dart';

/// محتوى الإعدادات والخصوصية بعد التحميل، من الأعلى إلى زر الخروج.
class AccountSettingsContent extends StatelessWidget {
  const AccountSettingsContent({super.key, required this.account});

  final StudentAccountModel account;

  void _comingSoon(BuildContext context) =>
      showAppSnackBar(context, context.l10n.comingSoon);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AccountSettingsCubit>();
    final state = context.watch<AccountSettingsCubit>().state;
    final prefs = state.preferences;
    // TODO(settings): تغيير وسيلة التواصل، والتفضيلات
    // التعليمية.
    return AppScrollPage(
      children: [
        SettingsProfileCard(account: account, onEdit: context.openProfileEdit),
        VerifiedContactCard(
          contact: account.contact,
          isVerified: account.isVerified,
          onChange: () => _comingSoon(context),
        ),
        AccountDataCard(
          onEducationPrefs: () => _comingSoon(context),
          onRecovery: () => context.push(AppRoutes.recoverAccount),
        ),
        NotificationSettingsCard(
          preferences: prefs,
          onChanged: (next) => cubit.update((_) => next),
        ),
        PrivacySettingsCard(
          showInMatching: prefs.showInMatching,
          onShowInMatchingChanged: (v) =>
              cubit.update((p) => p.copyWith(showInMatching: v)),
        ),
        SettingsLinks(
          gender: account.gender,
          onBlocked: () => context.push(AppRoutes.blockedStudents),
          onDocuments: () => showLegalDocumentsSheet(context),
          onTerms: () =>
              context.push(AppRoutes.legalDocument(LegalDocument.terms)),
          onHelp: context.openHelp,
        ),
        SignOutButton(isLoading: state.isSigningOut, onPressed: cubit.signOut),
      ],
    );
  }
}
