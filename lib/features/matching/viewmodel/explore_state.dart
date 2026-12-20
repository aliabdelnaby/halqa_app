import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../../skills/model/skill_category_model.dart';
import '../../skills/model/skills_catalog_model.dart';
import '../../skills/model/trending_skill_model.dart';
import '../model/match_suggestion_model.dart';

/// تبويبا صفحة الاكتشاف بترتيب ظهورهما.
enum ExploreTab { skills, students }

/// حالة صفحة الاكتشاف: البيانات، والتبويب، ونص البحث، والطالب المحدد.
class ExploreState extends Equatable {
  const ExploreState({
    this.status = LoadStatus.loading,
    this.tab = ExploreTab.students,
    this.query = '',
    this.students = const [],
    this.catalog,
    this.selectedStudentId,
  });

  final LoadStatus status;
  final ExploreTab tab;
  final String query;
  final List<MatchSuggestionModel> students;
  final SkillsCatalogModel? catalog;
  final String? selectedStudentId;

  String get _needle => query.trim().toLowerCase();

  bool _matches(Iterable<String> fields) =>
      _needle.isEmpty || fields.any((f) => f.toLowerCase().contains(_needle));

  /// البحث في الاسم والمهارات التي يعلّمها الطالب أو يريد تعلمها.
  List<MatchSuggestionModel> get visibleStudents => [
    for (final s in students)
      if (_matches([s.displayName, ...s.teaches, ...s.learns])) s,
  ];

  List<SkillCategoryModel> get visibleCategories => [
    for (final c in catalog?.categories ?? const <SkillCategoryModel>[])
      if (_matches([c.title, c.description])) c,
  ];

  List<TrendingSkillModel> get visibleTrending => [
    for (final t in catalog?.trending ?? const <TrendingSkillModel>[])
      if (_matches([t.title, t.categoryTitle])) t,
  ];

  ExploreState copyWith({
    LoadStatus? status,
    ExploreTab? tab,
    String? query,
    List<MatchSuggestionModel>? students,
    SkillsCatalogModel? catalog,
    String? selectedStudentId,
  }) => ExploreState(
    status: status ?? this.status,
    tab: tab ?? this.tab,
    query: query ?? this.query,
    students: students ?? this.students,
    catalog: catalog ?? this.catalog,
    selectedStudentId: selectedStudentId ?? this.selectedStudentId,
  );

  @override
  List<Object?> get props => [
    status,
    tab,
    query,
    students,
    catalog,
    selectedStudentId,
  ];
}
