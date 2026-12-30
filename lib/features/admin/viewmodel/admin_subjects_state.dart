import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/admin_subject_model.dart';

/// شرائح صفحة المواد.
enum AdminSubjectFilter { all, active, inactive }

/// نتيجة حذف مادة: [inUse] إن كانت في مهارات طالب.
enum AdminSubjectDeleteResult { done, inUse, failed }

/// حالة صفحة المواد: كلها، والبحث، والشريحة، و[isBusy] أثناء حفظ تعديل.
class AdminSubjectsState extends Equatable {
  const AdminSubjectsState({
    this.status = LoadStatus.loading,
    this.subjects = const [],
    this.query = '',
    this.filter = AdminSubjectFilter.all,
    this.isBusy = false,
  });

  final LoadStatus status;
  final List<AdminSubjectModel> subjects;
  final String query;
  final AdminSubjectFilter filter;
  final bool isBusy;

  int count(AdminSubjectFilter f) =>
      subjects.where((s) => _passes(s, f)).length;

  /// البحث بالاسم العربي أو الإنجليزي، بلا اعتبار لحالة الأحرف.
  List<AdminSubjectModel> get visible {
    final q = query.trim().toLowerCase();
    return [
      for (final s in subjects)
        if (_passes(s, filter) &&
            (q.isEmpty ||
                s.title.toLowerCase().contains(q) ||
                (s.titleEn?.toLowerCase().contains(q) ?? false)))
          s,
    ];
  }

  static bool _passes(AdminSubjectModel s, AdminSubjectFilter f) => switch (f) {
    AdminSubjectFilter.all => true,
    AdminSubjectFilter.active => s.isActive,
    AdminSubjectFilter.inactive => !s.isActive,
  };

  AdminSubjectsState copyWith({
    LoadStatus? status,
    List<AdminSubjectModel>? subjects,
    String? query,
    AdminSubjectFilter? filter,
    bool? isBusy,
  }) => AdminSubjectsState(
    status: status ?? this.status,
    subjects: subjects ?? this.subjects,
    query: query ?? this.query,
    filter: filter ?? this.filter,
    isBusy: isBusy ?? this.isBusy,
  );

  @override
  List<Object?> get props => [status, subjects, query, filter, isBusy];
}
