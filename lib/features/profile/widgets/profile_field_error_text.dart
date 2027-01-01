import '../../../l10n/app_localizations.dart';
import '../viewmodel/profile_edit_state.dart';

/// نص خطأ الحقل كما يظهر تحته.
extension ProfileFieldErrorText on ProfileFieldError {
  String text(AppLocalizations l10n) => switch (this) {
    ProfileFieldError.required => l10n.profileEditFieldRequired,
    ProfileFieldError.usernameInvalid => l10n.usernameInvalid,
    ProfileFieldError.usernameTaken => l10n.profileEditUsernameTaken,
    ProfileFieldError.contactInfo => l10n.contactInfoFieldError,
  };
}
