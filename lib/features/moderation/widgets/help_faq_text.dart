import '../../../l10n/app_localizations.dart';
import '../../auth/model/registration_model.dart';
import '../model/help_faq.dart';

/// نص السؤال وإجابته بلغة التطبيق وبجنس الطالب.
extension HelpFaqText on HelpFaq {
  String question(AppLocalizations l10n, StudentGender gender) =>
      switch (this) {
        HelpFaq.sessionLength => l10n.helpFaqSessionLengthQ,
        HelpFaq.whoStarts => l10n.helpFaqWhoStartsQ,
        HelpFaq.sessionCompletion => l10n.helpFaqCompletionQ,
        HelpFaq.publicProfile => l10n.helpFaqPublicProfileQ,
        HelpFaq.personalInfo => l10n.helpFaqPersonalInfoQ,
        HelpFaq.howToReport => l10n.helpFaqHowToReportQ(gender.name),
      };

  String answer(AppLocalizations l10n, StudentGender gender) {
    final g = gender.name;
    return switch (this) {
      HelpFaq.sessionLength => l10n.helpFaqSessionLengthA(g),
      HelpFaq.whoStarts => l10n.helpFaqWhoStartsA(g),
      HelpFaq.sessionCompletion => l10n.helpFaqCompletionA(g),
      HelpFaq.publicProfile => l10n.helpFaqPublicProfileA(g),
      HelpFaq.personalInfo => l10n.helpFaqPersonalInfoA(g),
      HelpFaq.howToReport => l10n.helpFaqHowToReportA(g),
    };
  }

  /// للبحث: السؤال أو إجابته يحتويان النص (دون حساسية لحالة الأحرف).
  bool matches(AppLocalizations l10n, StudentGender gender, String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return question(l10n, gender).toLowerCase().contains(q) ||
        answer(l10n, gender).toLowerCase().contains(q);
  }
}
