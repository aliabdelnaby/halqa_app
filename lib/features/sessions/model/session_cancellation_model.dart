import 'package:equatable/equatable.dart';

/// أسباب إلغاء الجلسة الجاهزة، و«سبب آخر» يكتبه الطالب. [peerNoShow] لا
/// يُختار من اللوحة: يكتبه «زميلي لم يحضر» من الشات.
enum SessionCancelReason { scheduleConflict, emergency, other, peerNoShow }

/// سبب الإلغاء الإجباري، يصل للزميل حتى يعرف لماذا أُلغيت الجلسة.
class SessionCancellationModel extends Equatable {
  const SessionCancellationModel({required this.reason, this.note});

  factory SessionCancellationModel.fromMap(Map<String, dynamic> map) =>
      SessionCancellationModel(
        reason: SessionCancelReason.values.byName(map['reason'] as String),
        note: map['note'] as String?,
      );

  /// أقصى طول للسبب المكتوب، كسبب الرفض.
  static const int maxNoteLength = 150;

  final SessionCancelReason reason;
  final String? note;

  /// «سبب آخر» لا يكتمل إلا بنص غير فارغ.
  bool get isValid =>
      reason != SessionCancelReason.other || (note?.trim().isNotEmpty ?? false);

  Map<String, dynamic> toMap() => {'reason': reason.name, 'note': note};

  @override
  List<Object?> get props => [reason, note];
}
