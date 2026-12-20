import 'package:equatable/equatable.dart';

/// خيارات الإشعارات والخصوصية التي يتحكم بها الطالب.
/// إظهار التقييمات بعد إرسال الطرفين قاعدة ثابتة، فليس هنا.
class AccountPreferencesModel extends Equatable {
  const AccountPreferencesModel({
    this.notifyMatches = true,
    this.notifyRequests = true,
    this.notifySessions = true,
    this.showInMatching = true,
  });

  factory AccountPreferencesModel.fromMap(Map<String, dynamic> map) =>
      AccountPreferencesModel(
        notifyMatches: map['notify_matches'] as bool? ?? true,
        notifyRequests: map['notify_requests'] as bool? ?? true,
        notifySessions: map['notify_sessions'] as bool? ?? true,
        showInMatching: map['show_in_matching'] as bool? ?? true,
      );

  final bool notifyMatches;
  final bool notifyRequests;
  final bool notifySessions;
  final bool showInMatching;

  AccountPreferencesModel copyWith({
    bool? notifyMatches,
    bool? notifyRequests,
    bool? notifySessions,
    bool? showInMatching,
  }) => AccountPreferencesModel(
    notifyMatches: notifyMatches ?? this.notifyMatches,
    notifyRequests: notifyRequests ?? this.notifyRequests,
    notifySessions: notifySessions ?? this.notifySessions,
    showInMatching: showInMatching ?? this.showInMatching,
  );

  Map<String, dynamic> toMap() => {
    'notify_matches': notifyMatches,
    'notify_requests': notifyRequests,
    'notify_sessions': notifySessions,
    'show_in_matching': showInMatching,
  };

  @override
  List<Object> get props => [
    notifyMatches,
    notifyRequests,
    notifySessions,
    showInMatching,
  ];
}
