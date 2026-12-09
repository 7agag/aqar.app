import '../../core/demo_mode/demo_mode_gate.dart';
import '../../core/error/exceptions.dart';
import '../../features/lease/data/datasources/lease_remote_datasource.dart';
import '../../features/lease/domain/entities/lease_entity.dart';
import '../builders/commerce_mocks.dart';
import '../demo_delay.dart';

class MockLeaseRemoteDataSource implements LeaseRemoteDataSource {
  final LeaseRemoteDataSource _live;
  final DemoModeGate _gate;

  const MockLeaseRemoteDataSource({
    required LeaseRemoteDataSource live,
    required DemoModeGate gate,
  })  : _live = live,
        _gate = gate;

  @override
  Future<List<LeaseEntity>> getLeasesAsRenter() async {
    if (!_gate.isDemoMode) return _live.getLeasesAsRenter();
    await demoDelay();
    return mockRenterLeases();
  }

  @override
  Future<List<LeaseEntity>> getLeasesAsOwner() async {
    if (!_gate.isDemoMode) return _live.getLeasesAsOwner();
    await demoDelay();
    return mockOwnerLeases();
  }

  @override
  Future<LeaseEntity> getLeaseById(String leaseId) async {
    if (!_gate.isDemoMode) return _live.getLeaseById(leaseId);
    await demoDelay();
    final lease = mockLeaseById(leaseId);
    if (lease == null) {
      throw ServerException('Demo lease $leaseId was not found.');
    }
    return lease;
  }
}
