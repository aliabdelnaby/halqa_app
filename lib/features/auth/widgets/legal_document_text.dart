import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../model/legal_document.dart';

/// نصوص كل وثيقة من ملفات الترجمة، ولونها وأيقونتها في التصميم.
extension LegalDocumentText on LegalDocument {
  /// الشروط والحماية بالبنفسجي، والخصوصية والجلسات بالتركوازي.
  bool get isTeal =>
      this == LegalDocument.privacy || this == LegalDocument.sessions;

  IconData get icon => switch (this) {
    LegalDocument.terms => Icons.description_outlined,
    LegalDocument.privacy => Icons.lock_outline,
    LegalDocument.safety => Icons.shield_outlined,
    LegalDocument.sessions => Icons.groups_outlined,
  };

  String title(AppLocalizations l10n) => switch (this) {
    LegalDocument.terms => l10n.legalTermsTitle,
    LegalDocument.privacy => l10n.legalPrivacyTitle,
    LegalDocument.safety => l10n.legalSafetyTitle,
    LegalDocument.sessions => l10n.legalSessionsTitle,
  };

  String heroTitle(AppLocalizations l10n) => switch (this) {
    LegalDocument.terms => l10n.legalTermsHeroTitle,
    LegalDocument.privacy => l10n.legalPrivacyHeroTitle,
    LegalDocument.safety => l10n.legalSafetyHeroTitle,
    LegalDocument.sessions => l10n.legalSessionsHeroTitle,
  };

  String summary(AppLocalizations l10n) => switch (this) {
    LegalDocument.terms => l10n.legalTermsSummary,
    LegalDocument.privacy => l10n.legalPrivacySummary,
    LegalDocument.safety => l10n.legalSafetySummary,
    LegalDocument.sessions => l10n.legalSessionsSummary,
  };

  String description(AppLocalizations l10n) => switch (this) {
    LegalDocument.terms => l10n.legalTermsDescription,
    LegalDocument.privacy => l10n.legalPrivacyDescription,
    LegalDocument.safety => l10n.legalSafetyDescription,
    LegalDocument.sessions => l10n.legalSessionsDescription,
  };

  String readLabel(AppLocalizations l10n) => switch (this) {
    LegalDocument.terms => l10n.legalTermsRead,
    LegalDocument.privacy => l10n.legalPrivacyRead,
    LegalDocument.safety => l10n.legalSafetyRead,
    LegalDocument.sessions => l10n.legalSessionsRead,
  };

  /// أقسام الوثيقة بالترتيب: (العنوان، النص).
  List<(String, String)> sections(AppLocalizations l10n) => switch (this) {
    LegalDocument.terms => [
      (l10n.legalTermsS0Title, l10n.legalTermsS0Body),
      (l10n.legalTermsS1Title, l10n.legalTermsS1Body),
      (l10n.legalTermsS2Title, l10n.legalTermsS2Body),
      (l10n.legalTermsS3Title, l10n.legalTermsS3Body),
      (l10n.legalTermsS4Title, l10n.legalTermsS4Body),
      (l10n.legalTermsS5Title, l10n.legalTermsS5Body),
      (l10n.legalTermsS6Title, l10n.legalTermsS6Body),
    ],
    LegalDocument.privacy => [
      (l10n.legalPrivacyS0Title, l10n.legalPrivacyS0Body),
      (l10n.legalPrivacyS1Title, l10n.legalPrivacyS1Body),
      (l10n.legalPrivacyS2Title, l10n.legalPrivacyS2Body),
      (l10n.legalPrivacyS3Title, l10n.legalPrivacyS3Body),
      (l10n.legalPrivacyS4Title, l10n.legalPrivacyS4Body),
      (l10n.legalPrivacyS5Title, l10n.legalPrivacyS5Body),
      (l10n.legalPrivacyS6Title, l10n.legalPrivacyS6Body),
    ],
    LegalDocument.safety => [
      (l10n.legalSafetyS0Title, l10n.legalSafetyS0Body),
      (l10n.legalSafetyS1Title, l10n.legalSafetyS1Body),
      (l10n.legalSafetyS2Title, l10n.legalSafetyS2Body),
      (l10n.legalSafetyS3Title, l10n.legalSafetyS3Body),
      (l10n.legalSafetyS4Title, l10n.legalSafetyS4Body),
      (l10n.legalSafetyS5Title, l10n.legalSafetyS5Body),
    ],
    LegalDocument.sessions => [
      (l10n.legalSessionsS0Title, l10n.legalSessionsS0Body),
      (l10n.legalSessionsS1Title, l10n.legalSessionsS1Body),
      (l10n.legalSessionsS2Title, l10n.legalSessionsS2Body),
      (l10n.legalSessionsS3Title, l10n.legalSessionsS3Body),
      (l10n.legalSessionsS4Title, l10n.legalSessionsS4Body),
      (l10n.legalSessionsS5Title, l10n.legalSessionsS5Body),
      (l10n.legalSessionsS6Title, l10n.legalSessionsS6Body),
    ],
  };
}
