import '../../core/demo_mode/demo_mode_gate.dart';
import '../../features/chat/data/datasources/chat_remote_datasource.dart';
import '../../features/chat/domain/entities/chat_message_entity.dart';
import '../../features/chat/domain/entities/chat_thread_entity.dart';
import '../builders/interaction_mocks.dart';
import '../demo_delay.dart';

class MockChatRemoteDataSource implements ChatRemoteDataSource {
  final ChatRemoteDataSource _live;
  final DemoModeGate _gate;

  const MockChatRemoteDataSource({
    required ChatRemoteDataSource live,
    required DemoModeGate gate,
  })  : _live = live,
        _gate = gate;

  @override
  Future<List<ChatThreadEntity>> getInbox() async {
    if (!_gate.isDemoMode) return _live.getInbox();
    await demoDelay();
    return mockChatThreads();
  }

  @override
  Future<List<ChatMessageEntity>> getChatHistory(String chatId) async {
    if (!_gate.isDemoMode) return _live.getChatHistory(chatId);
    await demoDelay();
    return mockChatHistory(chatId);
  }

  @override
  Future<Map<String, dynamic>> sendMessage({
    required String receiverId,
    required int propertyId,
    required String content,
  }) async {
    if (!_gate.isDemoMode) {
      return _live.sendMessage(
        receiverId: receiverId,
        propertyId: propertyId,
        content: content,
      );
    }
    await demoDelay();
    return mockSentMessageJson(content);
  }

  @override
  Future<void> markAsRead(String chatId) async {
    if (!_gate.isDemoMode) return _live.markAsRead(chatId);
    await demoDelay();
  }

  @override
  Future<void> deleteThread(String chatId) async {
    if (!_gate.isDemoMode) return _live.deleteThread(chatId);
    await demoDelay();
  }
}
