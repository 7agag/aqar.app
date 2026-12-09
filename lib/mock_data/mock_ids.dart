/// Stable identifiers shared by every mock builder.
class MockIds {
  MockIds._();

  static const String demoUserId = 'demo-user-1';
  static const String demoUserEmail = 'demo@aqar.app';
  static const String demoUserPassword = 'demo1234';

  static const String demoOwnerId = 'demo-owner-1';
  static const String demoRenterId = 'demo-renter-1';
  static const String demoPartnerId = 'demo-partner-1';

  static const int firstPropertyId = 101;

  static const List<int> propertyIds = [
    101,
    102,
    103,
    104,
    105,
    106,
    107,
    108,
    109,
    110,
    111,
    112,
  ];

  static const List<int> favoritePropertyIds = [101, 103, 106];

  /// Flip to `true` to preview how every list screen renders the empty state.
  /// Handy while QA-ing loading / empty / error branches.
  static const bool emptyLists = false;

  /// Flip to `true` to make the mock property list come back empty.
  static const bool emptyProperties = false;
}
