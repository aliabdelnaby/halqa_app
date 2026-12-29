import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../features/notifications/data/notifications_repository.dart';
import '../features/notifications/viewmodel/unread_notifications_cubit.dart';
import '../features/notifications/widgets/notification_arrival_listener.dart';
import '../features/profile/data/profile_repository.dart';
import '../features/profile/viewmodel/account_cubit.dart';
import '../features/settings/viewmodel/settings_cubit.dart';
import '../features/settings/viewmodel/settings_state.dart';
import 'account_resume_refresher.dart';

/// ما تحتاجه التبويبات كلها فوقها: حساب الطالب ونقطة جرس الإشعارات.
/// يُنشأ مع كل دخول، فلا يبقى شيء من حساب سابق.
class MainShellProviders extends StatelessWidget {
  const MainShellProviders({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (context) =>
            AccountCubit(context.read<ProfileRepository>())..load(),
      ),
      BlocProvider(
        create: (context) =>
            UnreadNotificationsCubit(context.read<NotificationsRepository>()),
      ),
    ],
    // تغيير اللغة يعيد تحميل الحساب فتظهر أسماء المواد باللغة الجديدة.
    child: BlocListener<SettingsCubit, SettingsState>(
      listenWhen: (before, after) => before.locale != after.locale,
      listener: (context, _) => context.read<AccountCubit>().load(quiet: true),
      // الإشعار الجديد (طلب، قبول، نقاط...) يحدّث عدّادات الحساب بهدوء.
      child: NotificationArrivalListener(
        onArrival: (context) => context.read<AccountCubit>().load(quiet: true),
        child: AccountResumeRefresher(child: child),
      ),
    ),
  );
}
