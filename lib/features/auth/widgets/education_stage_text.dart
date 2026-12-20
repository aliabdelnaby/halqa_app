import '../../../l10n/app_localizations.dart';
import '../model/student_profile_model.dart';

/// نصوص المراحل والصفوف من الترجمة، في مكان واحد لكل الشاشات.
extension EducationStageText on EducationStage {
  /// «المرحلة الثانوية».
  String title(AppLocalizations l10n) => switch (this) {
    EducationStage.primary => l10n.stagePrimary,
    EducationStage.intermediate => l10n.stageIntermediate,
    EducationStage.secondary => l10n.stageSecondary,
  };

  /// «ثانوي»، ويلي رقم الصف.
  String short(AppLocalizations l10n) => switch (this) {
    EducationStage.primary => l10n.stageShortPrimary,
    EducationStage.intermediate => l10n.stageShortIntermediate,
    EducationStage.secondary => l10n.stageShortSecondary,
  };

  /// «الثاني ثانوي».
  String gradeName(AppLocalizations l10n, int grade) =>
      l10n.gradeName('$grade', short(l10n));

  /// «المرحلة الثانوية • الصف الثاني ثانوي»، أو بلا كلمة «الصف» مع [short].
  String gradeLine(AppLocalizations l10n, int grade, {bool withPrefix = true}) {
    final name = gradeName(l10n, grade);
    return l10n.stageGradeLine(
      title(l10n),
      withPrefix ? l10n.gradeWithPrefix(name) : name,
    );
  }
}

/// المراحل التي تناسبها مهارة: «جميع المراحل»، أو «المرحلة الثانوية»،
/// أو «المرحلة المتوسطة والثانوية».
String stagesText(AppLocalizations l10n, List<EducationStage> stages) {
  String adjective(EducationStage stage) => switch (stage) {
    EducationStage.primary => l10n.stageAdjPrimary,
    EducationStage.intermediate => l10n.stageAdjIntermediate,
    EducationStage.secondary => l10n.stageAdjSecondary,
  };
  final sorted = [...stages]..sort((a, b) => a.index.compareTo(b.index));
  return switch (sorted) {
    [final only] => only.title(l10n),
    [final first, final second] => l10n.stagesPair(
      adjective(first),
      adjective(second),
    ),
    _ => l10n.stagesAll,
  };
}
