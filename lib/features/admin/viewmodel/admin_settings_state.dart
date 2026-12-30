import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/admin_settings_model.dart';

/// حالة تبويب الإعدادات، و[isBusy] أثناء حفظ أي تعديل.
class AdminSettingsState extends Equatable {
  const AdminSettingsState({
    this.status = LoadStatus.loading,
    this.settings,
    this.isBusy = false,
  });

  final LoadStatus status;
  final AdminSettingsModel? settings;
  final bool isBusy;

  AdminSettingsState copyWith({
    LoadStatus? status,
    AdminSettingsModel? settings,
    bool? isBusy,
  }) => AdminSettingsState(
    status: status ?? this.status,
    settings: settings ?? this.settings,
    isBusy: isBusy ?? this.isBusy,
  );

  @override
  List<Object?> get props => [status, settings, isBusy];
}
