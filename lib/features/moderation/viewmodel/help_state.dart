import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/help_faq.dart';
import '../model/support_report_model.dart';

/// مرحلة نموذج الدعم: يُكتب، أو يُرسل، أو أُرسل (فتظهر بطاقة النجاح).
enum SupportFormStatus { editing, sending, sent }

class HelpState extends Equatable {
  HelpState({
    this.status = LoadStatus.loading,
    this.tab = HelpTab.center,
    this.faqs = const [],
    this.reports = const [],
    this.query = '',
    this.formStatus = SupportFormStatus.editing,
    this.formVersion = 0,
    DateTime? now,
  }) : now = now ?? DateTime.now();

  final LoadStatus status;
  final HelpTab tab;
  final List<HelpFaq> faqs;
  final List<SupportReportModel> reports;

  /// نص البحث في الأسئلة كما كتبه الطالب.
  final String query;
  final SupportFormStatus formStatus;

  /// يزيد مع «إرسال طلب آخر» حتى يُبنى النموذج فارغاً من جديد.
  final int formVersion;

  /// لحظة التحميل، تُحسب منها أوقات البلاغات.
  final DateTime now;

  HelpState copyWith({
    LoadStatus? status,
    HelpTab? tab,
    List<HelpFaq>? faqs,
    List<SupportReportModel>? reports,
    String? query,
    SupportFormStatus? formStatus,
    int? formVersion,
    DateTime? now,
  }) => HelpState(
    status: status ?? this.status,
    tab: tab ?? this.tab,
    faqs: faqs ?? this.faqs,
    reports: reports ?? this.reports,
    query: query ?? this.query,
    formStatus: formStatus ?? this.formStatus,
    formVersion: formVersion ?? this.formVersion,
    now: now ?? this.now,
  );

  @override
  List<Object?> get props => [
    status,
    tab,
    faqs,
    reports,
    query,
    formStatus,
    formVersion,
    now,
  ];
}
