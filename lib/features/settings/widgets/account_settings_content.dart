import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../auth/model/legal_document.dart';
import '../../moderation/view/open_help.dart';
import '../../profile/model/student_account_model.dart';
import '../../profile/view/open_profile_edit.dart';
import '../viewmodel/account_settings_cubit.dart';
import 'account_data_card.dart';
import 'delete_account_button.dart';
import 'delete_account_dialog.dart';
import 'legal_documents_sheet.dart';
import 'notification_settings_card.dart';
import 'privacy_settings_card.dart';
import 'settings_links.dart';
import 'settings_profile_card.dart';
import 'sign_out_button.dart';
import 'verified_contact_card.dart';

/// محتوى الإعدادات والخصوصية بعد التحميل، من الأعلى إلى الخروج وحذف الحساب.
class AccountSettingsContent extends StatelessWidget {
  const AccountSettingsContent({super.key, required this.account});

  final StudentAccountModel account;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AccountSettingsCubit>();
    final state = context.watch<AccountSettingsCubit>().state;
    final prefs = state.preferences;
    // TODO(settings): زر «تغيير وسيلة التواصل» وبند «التفضيلات التعليمية»
    // مخفيان حتى تُبنى صفحتاهما (تمرير الدالة يُظهرهما).
    return AppScrollPage(
      children: [
        SettingsProfileCard(account: account, onEdit: context.openProfileEdit),
        VerifiedContactCard(
          contact: account.contact,
          isVerified: account.isVerified,
        ),
        AccountDataCard(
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
        DeleteAccountButton(
          isLoading: state.isDeletingAccount,
          onPressed: () async {
            if (await showDeleteAccountDialog(context)) cubit.deleteAccount();
          },
        ),
      ],
    );
  }
}
