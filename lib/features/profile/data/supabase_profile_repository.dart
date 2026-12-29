import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../auth/data/auth_repository.dart';
import '../../auth/model/contact_target_model.dart';
import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';
import '../../skills/data/subject_catalog.dart';
import '../model/profile_edit_model.dart';
import '../model/student_account_model.dart';
import '../model/weekly_availability_model.dart';
import 'profile_repository.dart';

/// حساب الطالب من Supabase: الملف العام من `profiles`، والجنس من
/// `student_private`، والمهارات من `skills`، والأرقام من `account_stats()`.
/// البريد من جلسة الطالب نفسه (لا يراه غيره).
class SupabaseProfileRepository implements ProfileRepository {
  /// [skillChanges] من «مهاراتي»: تعديل المهارات يغيّر مهارات الحساب.
  /// [sessionChanges] من «جلساتي»: الإلغاء والتقييم يغيّران أرقامه.
  /// [blockChanges] من الحظر: يلغي الطلبات المنتظرة فيتغير عدّاد الواردة.
  SupabaseProfileRepository(
    this._client,
    this._catalog, {
    Stream<void>? skillChanges,
    Stream<void>? sessionChanges,
    Stream<void>? blockChanges,
  }) {
    for (final source in [skillChanges, sessionChanges, blockChanges]) {
      source?.listen((_) => _changes.add(null));
    }
  }

  final SupabaseClient _client;
  final SubjectCatalog _catalog;
  final _changes = StreamController<void>.broadcast();

  User get _user => _client.auth.currentUser!;

  @override
  Stream<void> get changes => _changes.stream;

  @override
  Future<StudentAccountModel> fetchCurrentAccount() async {
    final id = _user.id;
    await _catalog.load();
    final (profile, private, skills, stats) = await (
      _client.from('profiles').select().eq('id', id).single(),
      _client.from('student_private').select('gender').eq('id', id).single(),
      _client
          .from('skills')
          .select('kind, subject_id, custom_title')
          .eq('owner_id', id)
          .order('created_at', ascending: true),
      _client.rpc<List<dynamic>>('account_stats'),
    ).wait;
    final numbers = stats.first as Map<String, dynamic>;
    List<String> titles(String kind) => [
      for (final s in skills)
        if (s['kind'] == kind) _catalog.subjectOf(s).title,
    ];
    return StudentAccountModel(
      // الحساب المكتمل له اسم دائماً (البداية توجّه الناقص لإكمال الملف).
      displayName: profile['display_name'] as String? ?? profile['username'],
      username: profile['username'] as String,
      gender: StudentGender.values.byName(private['gender'] as String),
      stage: EducationStage.values.byName(profile['stage'] as String),
      grade: profile['grade'] as int,
      contact: ContactTargetModel(
        channel: ContactChannel.values.byName(
          profile['contact_channel'] as String,
        ),
        destination: _user.email ?? '',
      ),
      schoolName: profile['school_name'] as String?,
      bio: profile['bio'] as String?,
      isVerified: _user.emailConfirmedAt != null,
      exchangesCount: numbers['exchanges_count'] as int,
      achievementPoints: numbers['achievement_points'] as int,
      rating: (numbers['rating'] as num?)?.toDouble(),
      incomingRequestsCount: numbers['incoming_requests_count'] as int,
      teachSkills: titles('teach'),
      learnSkills: titles('learn'),
    );
  }

  @override
  Future<void> updateProfile(ProfileEditModel profile) async {
    final p = profile.trimmed();
    final available = await _client.rpc<bool>(
      'username_available',
      params: {'p_username': p.username},
    );
    if (!available) throw const UsernameTakenException();
    try {
      await _client
          .from('profiles')
          .update({
            'display_name': p.displayName,
            'username': p.username,
            'bio': p.bio.isEmpty ? null : p.bio,
            'school_name': p.schoolName.isEmpty ? null : p.schoolName,
          })
          .eq('id', _user.id);
    } on PostgrestException catch (e) {
      // سبقه طالب آخر للاسم نفسه بين الفحص والحفظ.
      if (e.code == '23505') throw const UsernameTakenException();
      rethrow;
    }
    _changes.add(null);
  }

  @override
  Future<WeeklyAvailabilityModel> fetchAvailability() async {
    final rows = await _client
        .from('availability_slots')
        .select('weekday, period')
        .eq('owner_id', _user.id);
    return WeeklyAvailabilityModel.fromMap({'slots': rows});
  }

  /// الجدول كاملاً: نحذف القديم ونكتب الجديد، والحساب لا يعرض الأوقات
  /// فلا يُطلق تغييراً.
  @override
  Future<void> updateAvailability(WeeklyAvailabilityModel availability) {
    // الضغطات السريعة تحفظ بالترتيب واحدة بعد الأخرى، وإلا تداخل حذف
    // إحداها مع كتابة الأخرى فتتكرر الخانة ويفشل الحفظ.
    final run = _lastSave
        .catchError((Object _) {})
        .then((_) => _replaceAvailability(availability));
    _lastSave = run;
    return run;
  }

  Future<void> _lastSave = Future.value();

  Future<void> _replaceAvailability(
    WeeklyAvailabilityModel availability,
  ) async {
    final id = _user.id;
    await _client.from('availability_slots').delete().eq('owner_id', id);
    if (availability.isEmpty) return;
    await _client.from('availability_slots').upsert([
      for (final slot in availability.slots)
        {'owner_id': id, 'weekday': slot.weekday, 'period': slot.period.name},
    ], ignoreDuplicates: true);
  }
}
