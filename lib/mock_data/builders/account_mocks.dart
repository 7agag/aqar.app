import '../../features/auth/data/models/user_model.dart';
import '../../features/notifications/domain/entities/notification_entity.dart';
import '../../features/sponsor/domain/entities/sponsor_entity.dart';
import '../../features/subscription/domain/entities/subscription_entity.dart';
import '../json_helpers.dart';
import '../mock_ids.dart';

// ---------------------------------------------------------------------------
// Auth / profile
// ---------------------------------------------------------------------------

const Map<String, dynamic> mockUserJson = {
  'id': MockIds.demoUserId,
  'firstName': 'Ahmed',
  'secondName': 'Hassan',
  'email': MockIds.demoUserEmail,
  'properties': 4,
  'favorites': 3,
  'is_online': true,
  'is_verified': true,
};

UserModel mockUser({String? firstName, String? secondName, String? email}) {
  final json = Map<String, dynamic>.from(mockUserJson);
  if (firstName != null) json['firstName'] = firstName;
  if (secondName != null) json['secondName'] = secondName;
  if (email != null) json['email'] = email;
  return UserModel.fromJson(json);
}

// ---------------------------------------------------------------------------
// Notifications
// ---------------------------------------------------------------------------

List<Map<String, dynamic>> _buildNotificationJsons() {
  return [
    {
      'notification_id': 'notif-1',
      'receiver': MockIds.demoUserId,
      'event_type': 'rent_request',
      'notification_title': 'New rent request',
      'notification_body': 'Sara sent a rent request for your Maadi apartment.',
      'metadata': {'request_id': 'rr-001', 'property_id': 101},
      'viewed': false,
      'created_at': MockJson.isoHoursAgo(1),
    },
    {
      'notification_id': 'notif-2',
      'receiver': MockIds.demoUserId,
      'event_type': 'payment',
      'notification_title': 'Payment received',
      'notification_body': 'EGP 18,000 was added to your wallet.',
      'metadata': {'payment_id': 'pay-demo-1', 'property_id': 101},
      'viewed': false,
      'created_at': MockJson.isoHoursAgo(4),
    },
    {
      'notification_id': 'notif-3',
      'receiver': MockIds.demoUserId,
      'event_type': 'chat',
      'notification_title': 'رسالة جديدة',
      'notification_body': 'لديك رسالة جديدة من عمر خالد.',
      'metadata': {'chat_id': 'chat-1'},
      'viewed': false,
      'created_at': MockJson.isoHoursAgo(6),
    },
    {
      'notification_id': 'notif-4',
      'receiver': MockIds.demoUserId,
      'event_type': 'property_acception',
      'notification_title': 'Listing approved',
      'notification_body': 'Your property in Heliopolis is now live.',
      'metadata': {'property_id': 110},
      'viewed': true,
      'created_at': MockJson.isoHoursAgo(24),
    },
    {
      'notification_id': 'notif-5',
      'receiver': MockIds.demoUserId,
      'event_type': 'subscription',
      'notification_title': 'Subscription expiring soon',
      'notification_body': 'Your 3-month selling plan expires in 7 days.',
      'metadata': {'property_id': 107},
      'viewed': true,
      'created_at': MockJson.isoHoursAgo(30),
    },
    {
      'notification_id': 'notif-6',
      'receiver': MockIds.demoUserId,
      'event_type': 'review',
      'notification_title': 'New review',
      'notification_body': 'You received a new 5-star review. شكراً لك!',
      'metadata': {'property_id': 101, 'review_id': 'rev-1'},
      'viewed': true,
      'created_at': MockJson.isoHoursAgo(48),
    },
    {
      'notification_id': 'notif-7',
      'receiver': MockIds.demoUserId,
      'event_type': 'property_rejection',
      'notification_title': 'Documents required',
      'notification_body':
          'Please re-upload the ownership proof for your Maadi listing.',
      'metadata': {'property_id': 104},
      'viewed': true,
      'created_at': MockJson.isoHoursAgo(72),
    },
    {
      'notification_id': 'notif-8',
      'receiver': MockIds.demoUserId,
      'event_type': 'system',
      'notification_title': 'مرحباً بك في عقار',
      'notification_body': 'استكشف أفضل العقارات في مصر بسهولة.',
      'metadata': <String, dynamic>{},
      'viewed': true,
      'created_at': MockJson.isoHoursAgo(96),
    },
  ];
}

List<NotificationEntity> mockNotifications() {
  if (MockIds.emptyLists) return const <NotificationEntity>[];
  return _buildNotificationJsons().map(NotificationEntity.fromJson).toList();
}

int mockUnreadNotificationCount() =>
    mockNotifications().where((notification) => !notification.viewed).length;

// ---------------------------------------------------------------------------
// Subscription
// ---------------------------------------------------------------------------

Map<String, dynamic> mockSubscriptionJson({
  int propertyId = MockIds.firstPropertyId,
  int planMonths = 3,
  String status = 'PAID',
}) {
  return {
    'subscription_id': 'sub-demo-$propertyId',
    'property_id': propertyId,
    'owner_id': MockIds.demoUserId,
    'plan_months': planMonths,
    'amount': planMonths * 500,
    'status': status,
    'created_at': MockJson.isoDaysFromNow(-planMonths * 30),
  };
}

SubscriptionEntity mockSubscription({
  int propertyId = MockIds.firstPropertyId,
  int planMonths = 3,
  String status = 'PAID',
}) {
  return SubscriptionEntity.fromJson(
    mockSubscriptionJson(
      propertyId: propertyId,
      planMonths: planMonths,
      status: status,
    ),
  );
}

// ---------------------------------------------------------------------------
// Sponsorship
// ---------------------------------------------------------------------------

Map<String, dynamic> mockSponsorJson({
  int propertyId = MockIds.firstPropertyId,
  int duration = 7,
  String status = 'ACTIVE',
  String? url,
}) {
  return {
    'property_id': propertyId,
    'duration': duration,
    'amount': duration * 200,
    'url': url ?? '',
    'status': status,
  };
}

SponsorEntity mockSponsor({
  int propertyId = MockIds.firstPropertyId,
  int duration = 7,
  String? url,
}) {
  return SponsorEntity.fromJson(
    mockSponsorJson(
      propertyId: propertyId,
      duration: duration,
      url: url,
    ),
  );
}
