import 'package:dio/dio.dart';

import '../../core/demo_mode/demo_mode_gate.dart';
import '../../core/error/exceptions.dart';
import '../../features/property/data/datasources/property_remote_datasource.dart';
import '../../features/property/data/models/property_model.dart';
import '../../features/property/domain/entities/property_filter_params.dart';
import '../builders/property_mocks.dart';
import '../demo_delay.dart';

class MockPropertyRemoteDataSource implements PropertyRemoteDataSource {
  final PropertyRemoteDataSource _live;
  final DemoModeGate _gate;

  const MockPropertyRemoteDataSource({
    required PropertyRemoteDataSource live,
    required DemoModeGate gate,
  })  : _live = live,
        _gate = gate;

  @override
  Future<List<PropertyModel>> getProperties(PropertyFilterParams params) async {
    if (!_gate.isDemoMode) return _live.getProperties(params);
    await demoDelay();
    return filterMockProperties(params);
  }

  @override
  Future<PropertyModel> getPropertyById(int id) async {
    if (!_gate.isDemoMode) return _live.getPropertyById(id);
    await demoDelay();
    final property = mockPropertyById(id);
    if (property == null) {
      throw ServerException('Demo property #$id is not available.');
    }
    return property;
  }

  @override
  Future<List<PropertyModel>> getMyProperties() async {
    if (!_gate.isDemoMode) return _live.getMyProperties();
    await demoDelay();
    return mockMyProperties();
  }

  @override
  Future<void> addProperty(FormData formData) async {
    if (!_gate.isDemoMode) return _live.addProperty(formData);
    await demoDelay();
  }

  @override
  Future<void> editProperty(int id, Map<String, dynamic> data) async {
    if (!_gate.isDemoMode) return _live.editProperty(id, data);
    await demoDelay();
  }

  @override
  Future<void> editPropertyImages(int id, FormData formData) async {
    if (!_gate.isDemoMode) return _live.editPropertyImages(id, formData);
    await demoDelay();
  }

  @override
  Future<void> deleteProperty(int id) async {
    if (!_gate.isDemoMode) return _live.deleteProperty(id);
    await demoDelay();
  }

  @override
  Future<List<Map<String, dynamic>>> getBookedDates(int id) async {
    if (!_gate.isDemoMode) return _live.getBookedDates(id);
    await demoDelay();
    return mockBookedDates(id);
  }
}
