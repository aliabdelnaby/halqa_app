import 'package:equatable/equatable.dart';

/// أسباب رفض الطلب الجاهزة، و«سبب آخر» يكتبه الطالب.
enum RejectionReason {
  scheduleNotSuitable,
  cannotTeachSkill,
  skillNotNeeded,
  other,
}

/// سبب الرفض الإجباري: سبب جاهز، أو نص يكتبه الطالب مع «سبب آخر».
class RejectionReasonModel extends Equatable {
  const RejectionReasonModel({required this.reason, this.note});

  factory RejectionReasonModel.fromMap(Map<String, dynamic> map) =>
      RejectionReasonModel(
        reason: RejectionReason.values.byName(map['reason'] as String),
        note: map['note'] as String?,
      );

  /// أقصى طول للسبب المكتوب.
  static const int maxNoteLength = 150;

  final RejectionReason reason;
  final String? note;

  /// «سبب آخر» لا يكتمل إلا بنص غير فارغ.
  bool get isValid =>
      reason != RejectionReason.other || (note?.trim().isNotEmpty ?? false);

  Map<String, dynamic> toMap() => {'reason': reason.name, 'note': note};

  @override
  List<Object?> get props => [reason, note];
}
