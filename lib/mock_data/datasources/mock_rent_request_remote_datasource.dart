import '../../core/demo_mode/demo_mode_gate.dart';
import '../../core/error/exceptions.dart';
import '../../features/rent_request/data/datasources/rent_request_remote_datasource.dart';
import '../../features/rent_request/data/models/rent_request_model.dart';
import '../builders/interaction_mocks.dart';
import '../demo_delay.dart';

class MockRentRequestRemoteDataSource implements RentRequestRemoteDataSource {
  final RentRequestRemoteDataSource _live;
  final DemoModeGate _gate;

  const MockRentRequestRemoteDataSource({
    required RentRequestRemoteDataSource live,
    required DemoModeGate gate,
  })  : _live = live,
        _gate = gate;

  @override
  Future<RentRequestListModel> getRequests() async {
    if (!_gate.isDemoMode) return _live.getRequests();
    await demoDelay();
    return mockRentRequestList();
  }

  @override
  Future<Map<String, dynamic>> createRequest({
    required int propertyId,
    required String checkInDate,
    required String checkOutDate,
    required String rentingType,
  }) async {
    if (!_gate.isDemoMode) {
      return _live.createRequest(
        propertyId: propertyId,
        checkInDate: checkInDate,
        checkOutDate: checkOutDate,
        rentingType: rentingType,
      );
    }
    await demoDelay();
    return mockCreatedRentRequestJson(
      requestId: 'rr-demo-${DateTime.now().millisecondsSinceEpoch}',
      propertyId: propertyId,
      checkInDate: checkInDate,
      checkOutDate: checkOutDate,
      rentingType: rentingType,
    );
  }

  @override
  Future<void> acceptRequest(String requestId) async {
    if (!_gate.isDemoMode) return _live.acceptRequest(requestId);
    await demoDelay();
  }

  @override
  Future<void> rejectRequest(String requestId) async {
    if (!_gate.isDemoMode) return _live.rejectRequest(requestId);
    await demoDelay();
  }

  @override
  Future<void> cancelRequest(String requestId) async {
    if (!_gate.isDemoMode) return _live.cancelRequest(requestId);
    await demoDelay();
  }

  @override
  Future<RentRequestModel> getRequestById(String requestId) async {
    if (!_gate.isDemoMode) return _live.getRequestById(requestId);
    await demoDelay();
    final request = mockRentRequestById(requestId);
    if (request == null) {
      throw ServerException('Demo rent request $requestId was not found.');
    }
    return request;
  }
}
