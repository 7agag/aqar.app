/// Small helpers used by the builders so dates/images stay consistent.
class MockJson {
  MockJson._();

  static const List<String> _propertyImages = [
    'https://images.unsplash.com/photo-1564013799919-ab600027ffc6?w=900',
    'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=900',
    'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=900',
    'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=900',
    'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=900',
    'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=900',
    'https://images.unsplash.com/photo-1580587771525-78b9dba3b914?w=900',
    'https://images.unsplash.com/photo-1518780664697-55e3ad937233?w=900',
    'https://images.unsplash.com/photo-1449844908441-8829872d2607?w=900',
    'https://images.unsplash.com/photo-1570129477492-45c003edd2be?w=900',
    'https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=900',
    'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=900',
    'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=900',
    'https://images.unsplash.com/photo-1600566753086-00f18fb6b3ea?w=900',
  ];

  static String imageAt(int index) =>
      _propertyImages[index % _propertyImages.length];

  static List<String> imagesFor(int seed, {int count = 3}) =>
      List<String>.generate(count, (i) => imageAt(seed + i));

  static String nowIso() => DateTime.now().toIso8601String();

  static String isoDaysFromNow(int days) =>
      DateTime.now().add(Duration(days: days)).toIso8601String();

  static String dateOnlyDaysFromNow(int days) =>
      isoDaysFromNow(days).split('T').first;

  static String isoHoursAgo(int hours) =>
      DateTime.now().subtract(Duration(hours: hours)).toIso8601String();
}
