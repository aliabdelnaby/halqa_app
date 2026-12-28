import 'package:equatable/equatable.dart';

/// ملاحظات جاهزة في التقييم: ما أعجب الطالب (4 أو 5 نجوم)، أو ما يمكن
/// تحسينه (أقل من 4)، و«أخرى» بنص يكتبه.
enum RatingTag {
  clearExplanation,
  punctual,
  patient,
  goalsMet,
  usefulMaterials,
  late,
  unclearExplanation,
  goalsMissed,
  connectionIssue,
  other;

  static const positive = [
    clearExplanation,
    punctual,
    patient,
    goalsMet,
    usefulMaterials,
    other,
  ];
  static const improvement = [
    late,
    unclearExplanation,
    goalsMissed,
    connectionIssue,
    other,
  ];

  /// الملاحظات المناسبة لعدد النجوم.
  static List<RatingTag> forStars(int stars) =>
      stars >= SessionRatingModel.positiveFrom ? positive : improvement;
}

/// تقييم الطالب لجلسته. لا يظهر لزميله إلا بعد أن يرسل الطرفان.
class SessionRatingModel extends Equatable {
  const SessionRatingModel({
    required this.stars,
    this.tags = const {},
    this.note = '',
  });

  static const maxStars = 5;

  /// من 4 نجوم تصبح الملاحظات «ما الذي أعجبك؟».
  static const positiveFrom = 4;
  static const maxNoteLength = 150;

  final int stars;
  final Set<RatingTag> tags;

  /// نص «أخرى»، فارغ إن لم تُختر.
  final String note;

  Map<String, dynamic> toMap() => {
    'stars': stars,
    'tags': [for (final t in tags) t.name],
    'note': note,
  };

  @override
  List<Object?> get props => [stars, tags, note];
}
