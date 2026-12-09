import '../../core/demo_mode/demo_mode_gate.dart';
import '../../features/subscription/data/datasources/subscription_remote_data_source.dart';
import '../../features/subscription/domain/entities/subscription_entity.dart';
import '../builders/account_mocks.dart';
import '../demo_delay.dart';

class MockSubscriptionRemoteDataSource implements SubscriptionRemoteDataSource {
  final SubscriptionRemoteDataSource _live;
  final DemoModeGate _gate;

  const MockSubscriptionRemoteDataSource({
    required SubscriptionRemoteDataSource live,
    required DemoModeGate gate,
  })  : _live = live,
        _gate = gate;

  @override
  Future<SubscriptionEntity> getSubscription(int propertyId) async {
    if (!_gate.isDemoMode) return _live.getSubscription(propertyId);
    await demoDelay();
    return mockSubscription(propertyId: propertyId);
  }

  @override
  Future<SubscriptionEntity> createSubscription({
    required int propertyId,
    required int planMonths,
  }) async {
    if (!_gate.isDemoMode) {
      return _live.createSubscription(
        propertyId: propertyId,
        planMonths: planMonths,
      );
    }
    await demoDelay();
    return mockSubscription(
      propertyId: propertyId,
      planMonths: planMonths,
      status: 'UNPAID',
    );
  }
}
