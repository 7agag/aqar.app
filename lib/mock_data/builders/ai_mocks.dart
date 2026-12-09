import '../../features/ai/domain/entities/ai_response_entity.dart';
import 'property_mocks.dart';

/// Property payloads need both `property_type` and `listing_type` because the
/// AI mapper accepts either key.
List<Map<String, dynamic>> _aiPropertyPayloads() {
  return mockPropertyJsons.take(4).map((property) {
    final copy = Map<String, dynamic>.from(property);
    copy['listing_type'] = property['property_type'];
    return copy;
  }).toList();
}

List<Map<String, dynamic>> mockAiSearchResults() {
  final all = _aiPropertyPayloads();
  if (all.isEmpty) return const <Map<String, dynamic>>[];
  return all;
}

List<Map<String, dynamic>> mockAiRecommendations({int limit = 3}) {
  final all = _aiPropertyPayloads().skip(1).take(limit).toList();
  return all;
}

AiResponseEntity mockAiReply(String message) {
  final lower = message.toLowerCase();
  final wantsRent = lower.contains('rent') || lower.contains('إيجار');
  final properties = wantsRent
      ? mockPropertyJsons
          .where((property) => property['property_type'] == 'for_rent')
          .take(3)
          .map((property) {
          final copy = Map<String, dynamic>.from(property);
          copy['listing_type'] = property['property_type'];
          return copy;
        }).toList()
      : mockAiSearchResults();

  return AiResponseEntity.fromJson({
    'answer': wantsRent
        ? 'Here are three rental listings that match your budget. '
            'إليك ثلاثة عقارات للإيجار تناسب ميزانيتك.'
        : 'I found a few properties that match what you are looking for. '
            'وجدت بعض العقارات التي تناسب ما تبحث عنه.',
    'properties': properties,
  });
}
