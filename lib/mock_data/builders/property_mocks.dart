import '../../features/property/data/models/property_model.dart';
import '../../features/property/domain/entities/property_enums.dart';
import '../../features/property/domain/entities/property_filter_params.dart';
import '../json_helpers.dart';
import '../mock_ids.dart';

/// Builds a single property JSON matching `PropertyModel.fromJson` exactly.
Map<String, dynamic> mockPropertyJson({
  required int id,
  required String name,
  required String description,
  required String location,
  required double latitude,
  required double longitude,
  String pricingUnit = 'MONTH',
  num priceValue = 15000,
  num? pricePerDay,
  String size = '120',
  int bedrooms = 2,
  int beds = 2,
  int bathrooms = 2,
  String propertyType = 'for_rent',
  bool isVerified = true,
  bool isAvailable = true,
  bool isFurnished = true,
  bool isSponsored = false,
  String listingStatus = 'active',
  double rate = 4.7,
  int imageSeed = 0,
  String ownerId = MockIds.demoOwnerId,
  String ownerFirstName = 'Omar',
  String ownerSecondName = 'Khaled',
  String ownerEmail = 'owner@aqar.app',
}) {
  return {
    'property_id': id,
    'owner_id': ownerId,
    'property_name': name,
    'property_desc': description,
    'location': location,
    'latitude': latitude,
    'longitude': longitude,
    'pricing_unit': pricingUnit,
    'price_value': priceValue,
    'price_per_day': pricePerDay ?? (pricingUnit == 'DAY' ? priceValue : 0),
    'size': size,
    'bedrooms_no': bedrooms,
    'beds_no': beds,
    'bathrooms_no': bathrooms,
    'images': MockJson.imagesFor(imageSeed),
    'ownership_proofs': const <String>[],
    'is_verified': isVerified,
    'is_available': isAvailable,
    'is_furnished': isFurnished,
    'is_sponsored': isSponsored,
    'is_visible': true,
    'verification_status': isVerified ? 'APPROVED' : 'PENDING',
    'property_type': propertyType,
    'rate': rate,
    'listing_status': listingStatus,
    'listing_expiry': MockJson.isoDaysFromNow(60),
    'owner_first_name': ownerFirstName,
    'owner_second_name': ownerSecondName,
    'owner_email': ownerEmail,
  };
}

List<Map<String, dynamic>> _buildPropertyJsons() {
  return [
    mockPropertyJson(
      id: 101,
      name: 'Luxury Apartment in Maadi',
      description:
          'Bright three-bedroom apartment with a private garden and a large '
          'terrace. شقة مشمسة بثلاث غرف نوم وحديقة خاصة وتراس واسع.',
      location: 'Maadi, Cairo',
      latitude: 29.9602,
      longitude: 31.2569,
      priceValue: 18000,
      size: '145',
      bedrooms: 3,
      beds: 4,
      bathrooms: 2,
      isSponsored: true,
      rate: 4.9,
      imageSeed: 0,
      ownerId: MockIds.demoUserId,
      ownerFirstName: 'Ahmed',
      ownerSecondName: 'Hassan',
      ownerEmail: MockIds.demoUserEmail,
    ),
    mockPropertyJson(
      id: 102,
      name: 'شقة مفروشة في المعادي',
      description:
          'Fully furnished apartment, five minutes from the metro. '
          'شقة مفروشة بالكامل على بعد خمس دقائق من المترو.',
      location: 'Maadi, Cairo',
      latitude: 29.9551,
      longitude: 31.2612,
      priceValue: 9500,
      size: '90',
      bedrooms: 2,
      beds: 3,
      bathrooms: 1,
      rate: 4.5,
      imageSeed: 2,
    ),
    mockPropertyJson(
      id: 103,
      name: 'Modern Villa in New Cairo',
      description:
          'Standalone villa in a gated compound with a private pool and a '
          'landscaped garden. فيلا مستقلة داخل كومباوند بحمام سباحة وحديقة.',
      location: 'New Cairo, Cairo',
      latitude: 30.0305,
      longitude: 31.4721,
      priceValue: 45000,
      size: '320',
      bedrooms: 5,
      beds: 7,
      bathrooms: 4,
      rate: 5.0,
      imageSeed: 4,
      ownerFirstName: 'Sara',
      ownerSecondName: 'Mahmoud',
    ),
    mockPropertyJson(
      id: 104,
      name: 'Sea View Chalet - North Coast',
      description:
          'Two-bedroom chalet with a direct sea view and beach access. '
          'شاليه بغرفتي نوم بإطلالة مباشرة على البحر ومدخل خاص للشاطئ.',
      location: 'North Coast, Alexandria',
      latitude: 31.0502,
      longitude: 28.4011,
      pricingUnit: 'DAY',
      priceValue: 6500,
      size: '110',
      bedrooms: 2,
      beds: 4,
      bathrooms: 2,
      listingStatus: 'under_negotiation',
      rate: 4.8,
      imageSeed: 6,
      ownerId: MockIds.demoUserId,
      ownerFirstName: 'Ahmed',
      ownerSecondName: 'Hassan',
      ownerEmail: MockIds.demoUserEmail,
    ),
    mockPropertyJson(
      id: 105,
      name: 'Furnished Office in Downtown',
      description:
          'Open-plan office ready for immediate use, close to the business '
          'district. مكتب مجهز جاهز للاستخدام مباشرة بالقرب من منطقة الأعمال.',
      location: 'Downtown, Cairo',
      latitude: 30.0444,
      longitude: 31.2357,
      priceValue: 30000,
      size: '160',
      bedrooms: 0,
      beds: 0,
      bathrooms: 2,
      isFurnished: true,
      rate: 4.3,
      imageSeed: 8,
    ),
    mockPropertyJson(
      id: 106,
      name: 'Penthouse in Sheikh Zayed',
      description:
          'Penthouse with a rooftop terrace and panoramic city views. '
          'بنتهاوس بتراس على السطح وإطلالة بانورامية على المدينة.',
      location: 'Sheikh Zayed, Giza',
      latitude: 30.0131,
      longitude: 30.9734,
      pricingUnit: 'MONTH',
      priceValue: 4500000,
      size: '220',
      bedrooms: 4,
      beds: 5,
      bathrooms: 3,
      propertyType: 'for_sale',
      isFurnished: false,
      rate: 4.6,
      imageSeed: 10,
      ownerFirstName: 'Nour',
      ownerSecondName: 'Adel',
    ),
    mockPropertyJson(
      id: 107,
      name: 'Duplex in Alexandria Corniche',
      description:
          'Spacious duplex a few steps from the Corniche with a sea view. '
          'دوبلكس واسع على خطوات من الكورنيش بإطلالة على البحر.',
      location: 'Sidi Gaber, Alexandria',
      latitude: 31.2197,
      longitude: 29.9447,
      priceValue: 2800000,
      size: '180',
      bedrooms: 3,
      beds: 4,
      bathrooms: 2,
      propertyType: 'for_sale',
      isSponsored: true,
      isFurnished: false,
      rate: 4.4,
      imageSeed: 12,
      ownerId: MockIds.demoUserId,
      ownerFirstName: 'Ahmed',
      ownerSecondName: 'Hassan',
      ownerEmail: MockIds.demoUserEmail,
    ),
    mockPropertyJson(
      id: 108,
      name: 'Studio in Zamalek',
      description:
          'Compact, fully furnished studio perfect for a single tenant.',
      location: 'Zamalek, Cairo',
      latitude: 30.0601,
      longitude: 31.2196,
      priceValue: 12000,
      size: '60',
      bedrooms: 1,
      beds: 1,
      bathrooms: 1,
      rate: 4.2,
      imageSeed: 1,
    ),
    mockPropertyJson(
      id: 109,
      name: 'Family House in 6th of October',
      description:
          'Family home with a private garage and a large back garden. '
          'منزل عائلي بجراج خاص وحديقة خلفية كبيرة.',
      location: '6th of October, Giza',
      latitude: 29.9285,
      longitude: 30.9188,
      priceValue: 3200000,
      size: '250',
      bedrooms: 4,
      beds: 6,
      bathrooms: 3,
      propertyType: 'for_sale',
      isFurnished: false,
      rate: 4.5,
      imageSeed: 3,
      ownerFirstName: 'Mona',
      ownerSecondName: 'Farid',
    ),
    mockPropertyJson(
      id: 110,
      name: 'Roof Apartment in Heliopolis',
      description:
          'Sunny roof apartment with a private entrance and a small terrace. '
          'شقة على السطح مشمسة بمدخل خاص وتراس صغير.',
      location: 'Heliopolis, Cairo',
      latitude: 30.0896,
      longitude: 31.3297,
      priceValue: 14000,
      size: '130',
      bedrooms: 2,
      beds: 3,
      bathrooms: 2,
      rate: 4.7,
      imageSeed: 5,
      ownerId: MockIds.demoUserId,
      ownerFirstName: 'Ahmed',
      ownerSecondName: 'Hassan',
      ownerEmail: MockIds.demoUserEmail,
    ),
    mockPropertyJson(
      id: 111,
      name: 'Beach House in Ain Sokhna',
      description:
          'Chalet with a private garden, two minutes from the beach. '
          'شاليه بحديقة خاصة على بعد دقيقتين من الشاطئ.',
      location: 'Ain Sokhna, Suez',
      latitude: 29.6006,
      longitude: 32.3333,
      pricingUnit: 'DAY',
      priceValue: 8000,
      size: '140',
      bedrooms: 3,
      beds: 5,
      bathrooms: 2,
      rate: 4.6,
      imageSeed: 7,
    ),
    mockPropertyJson(
      id: 112,
      name: 'Commercial Shop in Nasr City',
      description:
          'Street-level shop in a busy commercial area with high footfall. '
          'محل تجاري على مستوى الشارع في منطقة تجارية مزدحمة.',
      location: 'Nasr City, Cairo',
      latitude: 30.0511,
      longitude: 31.3656,
      priceValue: 22000,
      size: '75',
      bedrooms: 0,
      beds: 0,
      bathrooms: 1,
      isFurnished: false,
      rate: 4.0,
      imageSeed: 9,
    ),
  ];
}

List<Map<String, dynamic>> get mockPropertyJsons => _buildPropertyJsons();

List<PropertyModel> mockProperties() {
  if (MockIds.emptyProperties) return const <PropertyModel>[];
  return mockPropertyJsons.map(PropertyModel.fromJson).toList();
}

PropertyModel? mockPropertyById(int id) {
  if (MockIds.emptyProperties) return null;
  final all = mockProperties();
  for (final property in all) {
    if (property.propertyId == id) return property;
  }
  return all.isEmpty ? null : all.first;
}

List<PropertyModel> mockMyProperties() {
  return mockProperties()
      .where((property) => property.ownerId == MockIds.demoUserId)
      .toList();
}

List<PropertyModel> mockFavoriteProperties() {
  return mockProperties()
      .where(
        (property) => MockIds.favoritePropertyIds.contains(property.propertyId),
      )
      .toList();
}

bool _matchesListingType(PropertyModel property, String? raw) {
  if (raw == null || raw.trim().isEmpty || raw == 'all') return true;
  final value = raw.toLowerCase();
  final wantsSale = value == 'forsale' ||
      value == 'for_sale' ||
      value == 'sale' ||
      value == 'buy';
  return wantsSale
      ? property.listingType == ListingType.forSale
      : property.listingType == ListingType.forRent;
}

List<PropertyModel> filterMockProperties(PropertyFilterParams params) {
  var list = mockProperties();

  list = list.where((p) => _matchesListingType(p, params.listingType)).toList();

  if (params.location != null && params.location!.trim().isNotEmpty) {
    final query = params.location!.trim().toLowerCase();
    list = list
        .where(
          (p) =>
              p.location.toLowerCase().contains(query) ||
              p.propertyName.toLowerCase().contains(query),
        )
        .toList();
  }

  if (params.minPrice != null) {
    list = list.where((p) => p.priceValue >= params.minPrice!).toList();
  }
  if (params.maxPrice != null) {
    list = list.where((p) => p.priceValue <= params.maxPrice!).toList();
  }
  if (params.minSize != null) {
    list = list
        .where((p) => (double.tryParse(p.size) ?? 0) >= params.minSize!)
        .toList();
  }
  if (params.maxSize != null) {
    list = list
        .where((p) => (double.tryParse(p.size) ?? 0) <= params.maxSize!)
        .toList();
  }
  if (params.bedrooms != null && params.bedrooms! > 0) {
    list = list.where((p) => p.bedroomsNo >= params.bedrooms!).toList();
  }
  if (params.bathrooms != null && params.bathrooms! > 0) {
    list = list.where((p) => p.bathroomsNo >= params.bathrooms!).toList();
  }
  if (params.featured == true) {
    list = list.where((p) => p.isSponsored).toList();
  }

  return list;
}

List<Map<String, dynamic>> mockBookedDates(int propertyId) {
  return [
    {
      'check_in_date': MockJson.dateOnlyDaysFromNow(12),
      'check_out_date': MockJson.dateOnlyDaysFromNow(18),
    },
    {
      'check_in_date': MockJson.dateOnlyDaysFromNow(35),
      'check_out_date': MockJson.dateOnlyDaysFromNow(41),
    },
  ];
}
