import '../../features/chat/domain/entities/chat_message_entity.dart';
import '../../features/chat/domain/entities/chat_thread_entity.dart';
import '../../features/purchase_request/domain/entities/purchase_request_entity.dart';
import '../../features/rent_request/data/models/rent_request_model.dart';
import '../../features/review/domain/entities/review_entity.dart';
import '../json_helpers.dart';
import '../mock_ids.dart';

// ---------------------------------------------------------------------------
// Chat
// ---------------------------------------------------------------------------

class MockChatPartner {
  final String id;
  final String name;
  const MockChatPartner(this.id, this.name);
}

const List<MockChatPartner> mockChatPartners = [
  MockChatPartner('demo-partner-1', 'Omar Khaled'),
  MockChatPartner('demo-partner-2', 'سارة محمود'),
  MockChatPartner('demo-partner-3', 'Nour Adel'),
  MockChatPartner('demo-partner-4', 'Mona Farid'),
  MockChatPartner('demo-partner-5', 'Karim Sami'),
];

List<Map<String, dynamic>> _buildThreadJsons() {
  return [
    {
      'chat_id': 'chat-1',
      'property_id': 101,
      'property_name': 'Luxury Apartment in Maadi',
      'property_images': [MockJson.imageAt(0)],
      'partner_name': 'Omar Khaled',
      'partner_id': 'demo-partner-1',
      'last_message': 'Is the apartment still available?',
      'last_message_time': MockJson.isoHoursAgo(1),
      'unread_count': 2,
      'is_property_deleted': false,
    },
    {
      'chat_id': 'chat-2',
      'property_id': 104,
      'property_name': 'Sea View Chalet - North Coast',
      'property_images': [MockJson.imageAt(6)],
      'partner_name': 'سارة محمود',
      'partner_id': 'demo-partner-2',
      'last_message': 'هل يمكنني المعاينة يوم الجمعة؟',
      'last_message_time': MockJson.isoHoursAgo(5),
      'unread_count': 1,
      'is_property_deleted': false,
    },
    {
      'chat_id': 'chat-3',
      'property_id': 107,
      'property_name': 'Duplex in Alexandria Corniche',
      'property_images': [MockJson.imageAt(12)],
      'partner_name': 'Nour Adel',
      'partner_id': 'demo-partner-3',
      'last_message': 'Thanks, I will transfer the deposit tomorrow.',
      'last_message_time': MockJson.isoHoursAgo(28),
      'unread_count': 0,
      'is_property_deleted': false,
    },
    {
      'chat_id': 'chat-4',
      'property_id': 110,
      'property_name': 'Roof Apartment in Heliopolis',
      'property_images': [MockJson.imageAt(5)],
      'partner_name': 'Mona Farid',
      'partner_id': 'demo-partner-4',
      'last_message': 'The lease document has been signed.',
      'last_message_time': MockJson.isoHoursAgo(52),
      'unread_count': 0,
      'is_property_deleted': false,
    },
    {
      'chat_id': 'chat-5',
      'property_id': 112,
      'property_name': 'Commercial Shop in Nasr City',
      'property_images': [MockJson.imageAt(9)],
      'partner_name': 'Karim Sami',
      'partner_id': 'demo-partner-5',
      'last_message': 'Can you share more photos of the shop?',
      'last_message_time': MockJson.isoHoursAgo(76),
      'unread_count': 3,
      'is_property_deleted': false,
    },
  ];
}

List<ChatThreadEntity> mockChatThreads() {
  if (MockIds.emptyLists) return const <ChatThreadEntity>[];
  return _buildThreadJsons().map(ChatThreadEntity.fromJson).toList();
}

List<Map<String, dynamic>> _buildMessageJsons(String chatId) {
  final thread = _buildThreadJsons().firstWhere(
    (json) => json['chat_id'] == chatId,
    orElse: () => _buildThreadJsons().first,
  );
  final partnerId = thread['partner_id'] as String;
  final partnerName = thread['partner_name'] as String;

  return [
    {
      'message_id': '$chatId-m1',
      'sender_id': MockIds.demoUserId,
      'content': 'Hello $partnerName, thanks for your interest.',
      'is_read': true,
      'created_at': MockJson.isoHoursAgo(30),
    },
    {
      'message_id': '$chatId-m2',
      'sender_id': partnerId,
      'content': 'Hi! I would like to know more about the property.',
      'is_read': true,
      'created_at': MockJson.isoHoursAgo(29),
    },
    {
      'message_id': '$chatId-m3',
      'sender_id': MockIds.demoUserId,
      'content': 'Sure. It is available and ready for viewing. '
          'الوحدة متاحة ويمكن معاينتها في أي وقت.',
      'is_read': true,
      'created_at': MockJson.isoHoursAgo(27),
    },
    {
      'message_id': '$chatId-m4',
      'sender_id': partnerId,
      'content': 'Is the price negotiable?',
      'is_read': true,
      'created_at': MockJson.isoHoursAgo(24),
    },
    {
      'message_id': '$chatId-m5',
      'sender_id': MockIds.demoUserId,
      'content': 'There is a small margin for negotiation. '
          'هناك مساحة بسيطة للتفاوض.',
      'is_read': true,
      'created_at': MockJson.isoHoursAgo(20),
    },
    {
      'message_id': '$chatId-m6',
      'sender_id': partnerId,
      'content': 'Great, can we schedule a visit this week?',
      'is_read': true,
      'created_at': MockJson.isoHoursAgo(12),
    },
    {
      'message_id': '$chatId-m7',
      'sender_id': partnerId,
      'content': thread['last_message'] as String,
      'is_read': false,
      'created_at': thread['last_message_time'] as String,
    },
  ];
}

List<ChatMessageEntity> mockChatHistory(String chatId) {
  if (MockIds.emptyLists) return const <ChatMessageEntity>[];
  return _buildMessageJsons(chatId).map(ChatMessageEntity.fromJson).toList();
}

Map<String, dynamic> mockSentMessageJson(String content) {
  return {
    'message_id': 'msg-${DateTime.now().millisecondsSinceEpoch}',
    'sender_id': MockIds.demoUserId,
    'content': content,
    'is_read': false,
    'created_at': MockJson.nowIso(),
  };
}

// ---------------------------------------------------------------------------
// Rent requests
// ---------------------------------------------------------------------------

Map<String, dynamic> _rentRequestJson({
  required String requestId,
  required int propertyId,
  required String renterId,
  required String rentingType,
  required String state,
  required num totalPrice,
  required int checkInOffset,
  required int checkOutOffset,
  required String perspective,
  required String propertyName,
  String? ownerId,
  String? paymentId,
  String? leaseId,
}) {
  return {
    'request_id': requestId,
    'property_id': propertyId,
    'renter_id': renterId,
    'renting_type': rentingType,
    'request_state': state,
    'total_price': totalPrice,
    'check_in_date': MockJson.dateOnlyDaysFromNow(checkInOffset),
    'check_out_date': MockJson.dateOnlyDaysFromNow(checkOutOffset),
    'created_at': MockJson.isoHoursAgo(24),
    'property_name': propertyName,
    'perspective': perspective,
    'owner_id': ownerId ?? MockIds.demoOwnerId,
    if (paymentId != null) 'payment_id': paymentId,
    if (leaseId != null) 'lease_id': leaseId,
  };
}

List<Map<String, dynamic>> _buildSentRentRequests() {
  return [
    _rentRequestJson(
      requestId: 'rr-sent-1',
      propertyId: 101,
      renterId: MockIds.demoUserId,
      rentingType: 'MONTH',
      state: 'PENDING',
      totalPrice: 18000,
      checkInOffset: 10,
      checkOutOffset: 190,
      perspective: 'sent',
      propertyName: 'Luxury Apartment in Maadi',
    ),
    _rentRequestJson(
      requestId: 'rr-sent-2',
      propertyId: 104,
      renterId: MockIds.demoUserId,
      rentingType: 'DAY',
      state: 'ACCEPTED',
      totalPrice: 6500,
      checkInOffset: 4,
      checkOutOffset: 9,
      perspective: 'sent',
      propertyName: 'Sea View Chalet - North Coast',
    ),
    _rentRequestJson(
      requestId: 'rr-sent-3',
      propertyId: 108,
      renterId: MockIds.demoUserId,
      rentingType: 'MONTH',
      state: 'PAYMENT_PENDING',
      totalPrice: 12000,
      checkInOffset: 14,
      checkOutOffset: 194,
      perspective: 'sent',
      propertyName: 'Studio in Zamalek',
      paymentId: 'pay-rr-3',
    ),
  ];
}

List<Map<String, dynamic>> _buildReceivedRentRequests() {
  return [
    _rentRequestJson(
      requestId: 'rr-recv-1',
      propertyId: 101,
      renterId: MockIds.demoRenterId,
      rentingType: 'MONTH',
      state: 'PENDING',
      totalPrice: 18000,
      checkInOffset: 7,
      checkOutOffset: 187,
      perspective: 'received',
      propertyName: 'Luxury Apartment in Maadi',
      ownerId: MockIds.demoUserId,
    ),
    _rentRequestJson(
      requestId: 'rr-recv-2',
      propertyId: 107,
      renterId: MockIds.demoRenterId,
      rentingType: 'MONTH',
      state: 'PAID',
      totalPrice: 2800000,
      checkInOffset: -20,
      checkOutOffset: 340,
      perspective: 'received',
      propertyName: 'Duplex in Alexandria Corniche',
      ownerId: MockIds.demoUserId,
      paymentId: 'pay-recv-2',
      leaseId: 'lease-demo-5',
    ),
    _rentRequestJson(
      requestId: 'rr-recv-3',
      propertyId: 110,
      renterId: MockIds.demoRenterId,
      rentingType: 'MONTH',
      state: 'REJECTED',
      totalPrice: 14000,
      checkInOffset: 21,
      checkOutOffset: 201,
      perspective: 'received',
      propertyName: 'Roof Apartment in Heliopolis',
      ownerId: MockIds.demoUserId,
    ),
  ];
}

RentRequestListModel mockRentRequestList() {
  if (MockIds.emptyLists) {
    return const RentRequestListModel(sent: [], received: []);
  }
  return RentRequestListModel.fromJson({
    'data': {
      'sent': _buildSentRentRequests(),
      'received': _buildReceivedRentRequests(),
    },
  });
}

RentRequestModel? mockRentRequestById(String requestId) {
  final all = [
    ..._buildSentRentRequests(),
    ..._buildReceivedRentRequests(),
  ];
  final match = all.where((json) => json['request_id'] == requestId);
  if (match.isEmpty) {
    return all.isEmpty ? null : RentRequestModel.fromJson(all.first);
  }
  return RentRequestModel.fromJson(match.first);
}

Map<String, dynamic> mockCreatedRentRequestJson({
  required String requestId,
  required int propertyId,
  required String checkInDate,
  required String checkOutDate,
  required String rentingType,
}) {
  return {
    'request_id': requestId,
    'property_id': propertyId,
    'renter_id': MockIds.demoUserId,
    'renting_type': rentingType,
    'request_state': 'PENDING',
    'total_price': 15000,
    'check_in_date': checkInDate,
    'check_out_date': checkOutDate,
    'created_at': MockJson.nowIso(),
    'property_name': 'Demo property',
    'perspective': 'sent',
  };
}

// ---------------------------------------------------------------------------
// Purchase requests
// ---------------------------------------------------------------------------

List<Map<String, dynamic>> _buildPurchaseRequestJsons() {
  return [
    {
      'request_id': 9001,
      'property_id': 106,
      'property_name': 'Penthouse in Sheikh Zayed',
      'images': MockJson.imageAt(10),
      'listing_status': 'active',
      'status': 'PENDING',
      'message': 'I would like to arrange a viewing this weekend.',
      'contact_unlocked': false,
      'created_at': MockJson.isoHoursAgo(8),
      'buyer_id': MockIds.demoUserId,
      'buyer_first_name': 'Ahmed',
      'buyer_second_name': 'Hassan',
      'buyer_email': MockIds.demoUserEmail,
      'owner_first_name': 'Nour',
      'owner_second_name': 'Adel',
    },
    {
      'request_id': 9002,
      'property_id': 107,
      'property_name': 'Duplex in Alexandria Corniche',
      'images': MockJson.imageAt(12),
      'listing_status': 'under_negotiation',
      'status': 'ACCEPTED',
      'message': 'Can you share the ownership documents?',
      'contact_unlocked': true,
      'created_at': MockJson.isoHoursAgo(40),
      'buyer_id': MockIds.demoUserId,
      'buyer_first_name': 'Ahmed',
      'buyer_second_name': 'Hassan',
      'buyer_email': MockIds.demoUserEmail,
      'owner_first_name': 'Ahmed',
      'owner_second_name': 'Hassan',
    },
    {
      'request_id': 9003,
      'property_id': 101,
      'property_name': 'Luxury Apartment in Maadi',
      'images': MockJson.imageAt(0),
      'listing_status': 'active',
      'status': 'PENDING',
      'message': 'Is the furniture included in the price?',
      'contact_unlocked': true,
      'created_at': MockJson.isoHoursAgo(15),
      'buyer_id': MockIds.demoRenterId,
      'buyer_first_name': 'Sara',
      'buyer_second_name': 'Mahmoud',
      'buyer_email': 'sara@example.com',
      'owner_first_name': 'Ahmed',
      'owner_second_name': 'Hassan',
    },
    {
      'request_id': 9004,
      'property_id': 110,
      'property_name': 'Roof Apartment in Heliopolis',
      'images': MockJson.imageAt(5),
      'listing_status': 'sold',
      'status': 'SOLD',
      'message': 'Deal completed, thank you.',
      'contact_unlocked': true,
      'created_at': MockJson.isoHoursAgo(120),
      'buyer_id': MockIds.demoRenterId,
      'buyer_first_name': 'Omar',
      'buyer_second_name': 'Khaled',
      'buyer_email': 'omar@example.com',
      'owner_first_name': 'Ahmed',
      'owner_second_name': 'Hassan',
    },
  ];
}

List<PurchaseRequestEntity> mockMyPurchaseRequests() {
  if (MockIds.emptyLists) return const <PurchaseRequestEntity>[];
  final all = _buildPurchaseRequestJsons();
  return all
      .where((json) => json['buyer_id'] == MockIds.demoUserId)
      .map(PurchaseRequestEntity.fromJson)
      .toList();
}

List<PurchaseRequestEntity> mockReceivedPurchaseRequests() {
  if (MockIds.emptyLists) return const <PurchaseRequestEntity>[];
  final all = _buildPurchaseRequestJsons();
  return all
      .where(
        (json) =>
            json['buyer_id'] != MockIds.demoUserId &&
            (json['owner_first_name'] == 'Ahmed'),
      )
      .map(PurchaseRequestEntity.fromJson)
      .toList();
}

// ---------------------------------------------------------------------------
// Reviews
// ---------------------------------------------------------------------------

List<Map<String, dynamic>> _buildReviewJsons() {
  return [
    {
      'review_id': 1,
      'property_id': 101,
      'rent_id': null,
      'rating': 5.0,
      'phrase': 'Wonderful apartment and a very responsive owner. '
          'شقة رائعة ومالك متعاون جداً.',
      'created_at': MockJson.isoHoursAgo(30),
      'first_name': 'Sara',
      'second_name': 'Mahmoud',
      'email': 'sara@example.com',
    },
    {
      'review_id': 2,
      'property_id': 101,
      'rent_id': 'lease-demo-5',
      'rating': 4.5,
      'phrase': 'Great location, exactly as described.',
      'created_at': MockJson.isoHoursAgo(90),
      'first_name': 'Omar',
      'second_name': 'Khaled',
      'email': 'omar@example.com',
    },
    {
      'review_id': 3,
      'property_id': 104,
      'rent_id': null,
      'rating': 5.0,
      'phrase': 'الإطلالة على البحر رائعة وال chalet نظيف جداً.',
      'created_at': MockJson.isoHoursAgo(150),
      'first_name': 'Mona',
      'second_name': 'Farid',
      'email': 'mona@example.com',
    },
    {
      'review_id': 4,
      'property_id': 107,
      'rent_id': null,
      'rating': 4.0,
      'phrase': 'Spacious duplex, but parking can be tricky.',
      'created_at': MockJson.isoHoursAgo(220),
      'first_name': 'Nour',
      'second_name': 'Adel',
      'email': 'nour@example.com',
    },
    {
      'review_id': 5,
      'property_id': 110,
      'rent_id': 'lease-demo-4',
      'rating': 4.5,
      'phrase': 'هادئ ومريح، والتعامل مع المالك كان ممتازاً.',
      'created_at': MockJson.isoHoursAgo(300),
      'first_name': 'Karim',
      'second_name': 'Sami',
      'email': 'karim@example.com',
    },
    {
      'review_id': 6,
      'property_id': 108,
      'rent_id': null,
      'rating': 3.5,
      'phrase': 'Small but well equipped. Good value for the area.',
      'created_at': MockJson.isoHoursAgo(400),
      'first_name': 'Yasmine',
      'second_name': 'Tarek',
      'email': 'yasmine@example.com',
    },
  ];
}

List<ReviewEntity> mockReviews({int? propertyId}) {
  if (MockIds.emptyLists) return const <ReviewEntity>[];
  final all = _buildReviewJsons().map(ReviewEntity.fromJson).toList();
  if (propertyId == null) return all;
  return all.where((review) => review.propertyId == propertyId).toList();
}
