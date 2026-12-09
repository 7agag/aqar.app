import '../../core/demo_mode/demo_mode_gate.dart';
import '../../features/review/data/datasources/review_remote_data_source.dart';
import '../../features/review/domain/entities/review_entity.dart';
import '../builders/interaction_mocks.dart';
import '../demo_delay.dart';

class MockReviewRemoteDataSource implements ReviewRemoteDataSource {
  final ReviewRemoteDataSource _live;
  final DemoModeGate _gate;

  const MockReviewRemoteDataSource({
    required ReviewRemoteDataSource live,
    required DemoModeGate gate,
  })  : _live = live,
        _gate = gate;

  @override
  Future<List<ReviewEntity>> getReviews({int? propertyId}) async {
    if (!_gate.isDemoMode) return _live.getReviews(propertyId: propertyId);
    await demoDelay();
    return mockReviews(propertyId: propertyId);
  }

  @override
  Future<void> addReview({
    required double rating,
    required String phrase,
    int? propertyId,
    String? rentId,
    String? leaseId,
  }) async {
    if (!_gate.isDemoMode) {
      return _live.addReview(
        rating: rating,
        phrase: phrase,
        propertyId: propertyId,
        rentId: rentId,
        leaseId: leaseId,
      );
    }
    await demoDelay();
  }
}
