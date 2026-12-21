import 'package:equatable/equatable.dart';

/// أسباب البلاغ الجاهزة، و«أخرى» يكتبها الطالب.
enum ReportReason {
  inappropriateBehavior,
  misleadingInfo,
  personalDataRequest,
  other,
}

/// بلاغ عن طالب: سبب جاهز، أو نص مكتوب مع «أخرى».
class StudentReportModel extends Equatable {
  const StudentReportModel({required this.reason, this.note});

  factory StudentReportModel.fromMap(Map<String, dynamic> map) =>
      StudentReportModel(
        reason: ReportReason.values.byName(map['reason'] as String),
        note: map['note'] as String?,
      );

  /// أقصى طول للسبب المكتوب (كسبب رفض الطلب).
  static const int maxNoteLength = 150;

  final ReportReason reason;
  final String? note;

  /// «أخرى» لا يكتمل إلا بنص غير فارغ.
  bool get isValid =>
      reason != ReportReason.other || (note?.trim().isNotEmpty ?? false);

  Map<String, dynamic> toMap() => {'reason': reason.name, 'note': note};

  @override
  List<Object?> get props => [reason, note];
}
