import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../model/student_account_model.dart';
import 'profile_edit_section.dart';
import 'profile_info_row.dart';

/// «بيانات الحساب»: وسيلة التحقق مخفية جزئياً بوسم «موثّق» (لا تُغيَّر من هنا
/// لأنها تحتاج رمز تحقق جديداً)، ورابط تغيير كلمة المرور.
class ProfileAccountCard extends StatelessWidget {
  const ProfileAccountCard({
    super.key,
    required this.account,
    this.onChangePassword,
  });

  final StudentAccountModel account;

  /// بلا قيمة يختفي الرابط حتى تُبنى صفحته.
  final VoidCallback? onChangePassword;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    return ProfileEditSection(
      title: l10n.profileEditAccountTitle,
      locked: true,
      children: [
        ProfileInfoRow(
          label: l10n.profileEditContactLabel,
          value: account.contact.masked,
          valueDirection: TextDirection.ltr,
          trailing: account.isVerified
              ? AppStatusChip(
                  label: l10n.settingsVerifiedTag,
                  tone: AppChipTone.success,
                )
              : const SizedBox.shrink(),
        ),
        if (onChangePassword case final onTap?)
          ProfileInfoRow(
            value: l10n.profileEditChangePassword,
            onTap: onTap,
            // السهم يشير للأمام وينعكس مع اتجاه اللغة.
            trailing: Icon(
              Icons.chevron_right,
              size: AppSizes.iconLg,
              color: colors.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}
