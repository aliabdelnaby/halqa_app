import 'dart:async';

import '../model/blocked_student_model.dart';
import '../model/student_report_model.dart';

/// مخزن وهمي في الذاكرة للحظر والبلاغات حتى يُغلق التطبيق. يقرؤه مستودع
/// التطابق الوهمي ليخفي المحظورين، ويُبلغه بكل تغيير ليعيد التحميل.
class MockModerationStore {
  final List<BlockedStudentModel> _blocked = [];
  final List<(String, StudentReportModel)> reports = [];
  final _changes = StreamController<void>.broadcast();

  List<BlockedStudentModel> get blocked => List.unmodifiable(_blocked);

  Set<String> get blockedIds => {for (final s in _blocked) s.id};

  /// يُطلق بعد كل حظر أو إلغاء حظر.
  Stream<void> get changes => _changes.stream;

  void block(BlockedStudentModel student) {
    if (blockedIds.contains(student.id)) return;
    _blocked.insert(0, student);
    _changes.add(null);
  }

  void unblock(String id) {
    _blocked.removeWhere((s) => s.id == id);
    _changes.add(null);
  }
}
