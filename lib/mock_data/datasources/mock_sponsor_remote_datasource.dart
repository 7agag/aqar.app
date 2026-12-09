import '../../core/demo_mode/demo_mode_gate.dart';
import '../../features/sponsor/data/datasources/sponsor_remote_data_source.dart';
import '../../features/sponsor/domain/entities/sponsor_entity.dart';
import '../builders/account_mocks.dart';
import '../demo_delay.dart';

class MockSponsorRemoteDataSource implements SponsorRemoteDataSource {
  final SponsorRemoteDataSource _live;
  final DemoModeGate _gate;

  const MockSponsorRemoteDataSource({
    required SponsorRemoteDataSource live,
    required DemoModeGate gate,
  })  : _live = live,
        _gate = gate;

  @override
  Future<SponsorEntity> createCheckout({
    required int propertyId,
    required int duration,
    required String redirect,
  }) async {
    if (!_gate.isDemoMode) {
      return _live.createCheckout(
        propertyId: propertyId,
        duration: duration,
        redirect: redirect,
      );
    }
    await demoDelay();
    return mockSponsor(
      propertyId: propertyId,
      duration: duration,
      url: redirect,
    );
  }
}
