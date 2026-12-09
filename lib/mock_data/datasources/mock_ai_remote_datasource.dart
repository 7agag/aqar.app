import '../../core/demo_mode/demo_mode_gate.dart';
import '../../features/ai/data/datasources/ai_remote_datasource.dart';
import '../../features/ai/domain/entities/ai_response_entity.dart';
import '../builders/ai_mocks.dart';
import '../demo_delay.dart';

class MockAiRemoteDataSource implements AiRemoteDataSource {
  final AiRemoteDataSource _live;
  final DemoModeGate _gate;

  const MockAiRemoteDataSource({
    required AiRemoteDataSource live,
    required DemoModeGate gate,
  })  : _live = live,
        _gate = gate;

  @override
  Future<AiResponseEntity> sendChatMessage(
    String sessionId,
    String message,
  ) async {
    if (!_gate.isDemoMode) return _live.sendChatMessage(sessionId, message);
    await demoDelay(const Duration(milliseconds: 600));
    return mockAiReply(message);
  }

  @override
  Future<List<Map<String, dynamic>>> searchProperties(String query) async {
    if (!_gate.isDemoMode) return _live.searchProperties(query);
    await demoDelay();
    return mockAiSearchResults();
  }

  @override
  Future<List<Map<String, dynamic>>> recommendSimilarProperties({
    required String description,
    required String sessionId,
    required List<int> propertyIds,
    required int limit,
  }) async {
    if (!_gate.isDemoMode) {
      return _live.recommendSimilarProperties(
        description: description,
        sessionId: sessionId,
        propertyIds: propertyIds,
        limit: limit,
      );
    }
    await demoDelay();
    return mockAiRecommendations(limit: limit);
  }
}
