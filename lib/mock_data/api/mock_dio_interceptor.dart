import 'package:dio/dio.dart';

import '../../core/demo_mode/demo_mode_gate.dart';
import '../builders/account_mocks.dart';
import '../builders/property_mocks.dart';
import '../demo_delay.dart';

/// Safety net for the handful of screens that call `Dio` directly instead of
/// going through a repository / data source.
///
/// When demo mode is on this intercepts the request and resolves it locally,
/// so no request ever leaves the device. When demo mode is off it is a no-op.
class MockDioInterceptor extends Interceptor {
  final DemoModeGate _gate;

  MockDioInterceptor(this._gate);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!_gate.isDemoMode) {
      handler.next(options);
      return;
    }

    final method = options.method.toUpperCase();
    final path = options.path.split('?').first;
    final data = _resolve(method, path, options);

    // The add-property screen specifically expects 201 for a successful
    // create, so mirror the real API.
    final statusCode = (method == 'POST' && path == '/property') ? 201 : 200;

    await demoDelay();
    handler.resolve(
      Response<dynamic>(
        requestOptions: options,
        statusCode: statusCode,
        data: data,
      ),
    );
  }

  dynamic _resolve(String method, String path, RequestOptions options) {
    // GET /property/:id — used by subscription, selling-plan and payment
    // verification screens.
    final propertyMatch = RegExp(r'^/property/(\d+)$').firstMatch(path);
    if (method == 'GET' && propertyMatch != null) {
      final id = int.tryParse(propertyMatch.group(1)!) ?? 0;
      return _propertyPayload(id);
    }

    // GET /property/my-properties
    if (method == 'GET' && path == '/property/my-properties') {
      return mockMyProperties().map(_propertyToJson).toList();
    }

    // GET /property/:id/booked-dates
    final bookedMatch =
        RegExp(r'^/property/(\d+)/booked-dates$').firstMatch(path);
    if (method == 'GET' && bookedMatch != null) {
      final id = int.tryParse(bookedMatch.group(1)!) ?? 0;
      return mockBookedDates(id);
    }

    // /subscription/:propertyId
    final subscriptionMatch = RegExp(r'^/subscription/(\d+)$').firstMatch(path);
    if (subscriptionMatch != null) {
      final propertyId = int.tryParse(subscriptionMatch.group(1)!) ?? 0;
      final planMonths = _readInt(options.data, 'planMonths') ?? 3;
      return mockSubscriptionJson(
        propertyId: propertyId,
        planMonths: planMonths,
        status: method == 'POST' ? 'UNPAID' : 'PAID',
      );
    }

    // POST /api/payment/ — returns a URL that resolves straight to the
    // payment callback so the webview closes with a success result.
    if (path == '/api/payment' || path == '/api/payment/') {
      return {
        'url': _callbackUrl(options),
        'payment_id': 'pay-demo-${DateTime.now().millisecondsSinceEpoch}',
      };
    }

    // POST /api/sponser
    if (path == '/api/sponser') {
      final propertyId = _readInt(options.data, 'property_id') ?? 0;
      final duration = _readInt(options.data, 'duration') ?? 7;
      return {
        'property_id': propertyId,
        'duration': duration,
        'amount': duration * 200,
        'url': _callbackUrl(options),
        'status': 'PENDING',
      };
    }

    // POST /property (create listing)
    if (method == 'POST' && path == '/property') {
      return {
        'property_id': 9999,
        'message': 'Demo listing created successfully.',
        'success': true,
      };
    }

    // PUT /property/:id/images and any other property mutation.
    if ((method == 'PUT' || method == 'PATCH') &&
        path.startsWith('/property/')) {
      return {
        'message': 'Demo property updated successfully.',
        'success': true,
      };
    }

    if (method == 'DELETE' && path.startsWith('/property/')) {
      return {
        'message': 'Demo property deleted successfully.',
        'success': true,
      };
    }

    // Any remaining read in demo mode returns an empty object rather than
    // hitting the network.
    if (method == 'GET') return <String, dynamic>{};

    return {
      'message': 'Demo mode: action simulated successfully.',
      'success': true,
    };
  }

  Map<String, dynamic> _propertyPayload(int id) {
    final property = mockPropertyById(id) ?? mockProperties().first;
    final json = _propertyToJson(property);
    // Payment verification checks these flags, so make the demo property
    // look active and sponsored.
    json['listing_status'] = 'active';
    json['is_sponsored'] = true;
    json['is_verified'] = true;
    json['is_available'] = true;
    return json;
  }

  Map<String, dynamic> _propertyToJson(dynamic property) {
    return {
      'property_id': property.propertyId,
      'owner_id': property.ownerId,
      'property_name': property.propertyName,
      'property_desc': property.propertyDesc,
      'location': property.location,
      'latitude': property.latitude,
      'longitude': property.longitude,
      'pricing_unit': property.pricingUnit.value,
      'price_value': property.priceValue,
      'price_per_day': property.pricePerDay,
      'size': property.size,
      'bedrooms_no': property.bedroomsNo,
      'beds_no': property.bedsNo,
      'bathrooms_no': property.bathroomsNo,
      'images': property.images,
      'ownership_proofs': property.ownershipProofs,
      'is_verified': property.isVerified,
      'is_available': property.isAvailable,
      'is_furnished': property.isFurnished,
      'is_sponsored': property.isSponsored,
      'is_visible': property.isVisible,
      'property_type': property.listingType.value,
      'rate': property.rate,
      'listing_status': property.listingStatus?.value,
      'listing_expiry': property.listingExpiry?.toIso8601String(),
      'owner_first_name': property.ownerFirstName,
      'owner_second_name': property.ownerSecondName,
      'owner_email': property.ownerEmail,
    };
  }

  int? _readInt(dynamic body, String key) {
    if (body is! Map) return null;
    final value = body[key];
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }

  String _callbackUrl(RequestOptions options) {
    final body = options.data;
    final redirect = body is Map ? body['redirect']?.toString() : null;
    final base = (redirect != null && redirect.isNotEmpty)
        ? redirect
        : 'https://aqar-tan.vercel.app/payment-callback';
    final separator = base.contains('?') ? '&' : '?';
    return '$base${separator}status=success';
  }
}
