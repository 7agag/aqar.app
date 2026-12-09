import '../../core/demo_mode/demo_mode_gate.dart';
import '../../features/purchase_request/data/datasources/purchase_request_remote_data_source.dart';
import '../../features/purchase_request/domain/entities/purchase_request_entity.dart';
import '../builders/interaction_mocks.dart';
import '../demo_delay.dart';

class MockPurchaseRequestRemoteDataSource
    implements PurchaseRequestRemoteDataSource {
  final PurchaseRequestRemoteDataSource _live;
  final DemoModeGate _gate;

  const MockPurchaseRequestRemoteDataSource({
    required PurchaseRequestRemoteDataSource live,
    required DemoModeGate gate,
  })  : _live = live,
        _gate = gate;

  @override
  Future<List<PurchaseRequestEntity>> getMyRequests() async {
    if (!_gate.isDemoMode) return _live.getMyRequests();
    await demoDelay();
    return mockMyPurchaseRequests();
  }

  @override
  Future<List<PurchaseRequestEntity>> getReceivedRequests() async {
    if (!_gate.isDemoMode) return _live.getReceivedRequests();
    await demoDelay();
    return mockReceivedPurchaseRequests();
  }

  @override
  Future<String> createRequest(int propertyId, String? message) async {
    if (!_gate.isDemoMode) return _live.createRequest(propertyId, message);
    await demoDelay();
    return 'pr-demo-${DateTime.now().millisecondsSinceEpoch}';
  }

  @override
  Future<String> updateRequestStatus(String requestId, String status) async {
    if (!_gate.isDemoMode) {
      return _live.updateRequestStatus(requestId, status);
    }
    await demoDelay();
    return status;
  }

  @override
  Future<String> cancelRequest(String requestId) async {
    if (!_gate.isDemoMode) return _live.cancelRequest(requestId);
    await demoDelay();
    return 'CANCELLED';
  }

  @override
  Future<String> markPropertySold(int propertyId) async {
    if (!_gate.isDemoMode) return _live.markPropertySold(propertyId);
    await demoDelay();
    return 'SOLD';
  }
}
