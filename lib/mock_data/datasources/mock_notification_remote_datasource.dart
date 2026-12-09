import '../../core/demo_mode/demo_mode_gate.dart';
import '../../features/notifications/data/datasources/notification_remote_datasource.dart';
import '../../features/notifications/domain/entities/notification_entity.dart';
import '../builders/account_mocks.dart';
import '../demo_delay.dart';

class MockNotificationRemoteDataSource
    implements NotificationRemoteDataSource {
  final NotificationRemoteDataSource _live;
  final DemoModeGate _gate;

  const MockNotificationRemoteDataSource({
    required NotificationRemoteDataSource live,
    required DemoModeGate gate,
  })  : _live = live,
        _gate = gate;

  @override
  Future<(List<NotificationEntity>, int)> getNotifications() async {
    if (!_gate.isDemoMode) return _live.getNotifications();
    await demoDelay();
    final notifications = mockNotifications();
    return (notifications, mockUnreadNotificationCount());
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    if (!_gate.isDemoMode) return _live.markAsRead(notificationId);
    await demoDelay();
  }

  @override
  Future<void> updatePreferences({required bool email, required bool sms}) async {
    if (!_gate.isDemoMode) {
      return _live.updatePreferences(email: email, sms: sms);
    }
    await demoDelay();
  }
}
