import '../../../l10n/app_localizations.dart';
import '../model/my_skill_model.dart';

/// نص مستوى الإتقان من الترجمة.
extension SkillLevelText on SkillLevel {
  String label(AppLocalizations l10n) => switch (this) {
    SkillLevel.beginner => l10n.skillLevelBeginner,
    SkillLevel.intermediate => l10n.skillLevelIntermediate,
    SkillLevel.advanced => l10n.skillLevelAdvanced,
  };
}
