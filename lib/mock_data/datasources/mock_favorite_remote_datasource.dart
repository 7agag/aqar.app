import '../../core/demo_mode/demo_mode_gate.dart';
import '../../features/favorite/data/datasources/favorite_remote_data_source.dart';
import '../../features/property/data/models/property_model.dart';
import '../builders/property_mocks.dart';
import '../demo_delay.dart';

class MockFavoriteRemoteDataSource implements FavoriteRemoteDataSource {
  final FavoriteRemoteDataSource _live;
  final DemoModeGate _gate;

  /// In-memory favorites so add/remove feels alive during the session.
  final Set<int> _favoriteIds = {
    101,
    103,
    106,
  };

  MockFavoriteRemoteDataSource({
    required FavoriteRemoteDataSource live,
    required DemoModeGate gate,
  })  : _live = live,
        _gate = gate;

  @override
  Future<void> addToFavorites(int propertyId) async {
    if (!_gate.isDemoMode) return _live.addToFavorites(propertyId);
    await demoDelay();
    _favoriteIds.add(propertyId);
  }

  @override
  Future<void> removeFromFavorites(int propertyId) async {
    if (!_gate.isDemoMode) return _live.removeFromFavorites(propertyId);
    await demoDelay();
    _favoriteIds.remove(propertyId);
  }

  @override
  Future<List<PropertyModel>> getUserFavorites() async {
    if (!_gate.isDemoMode) return _live.getUserFavorites();
    await demoDelay();
    return mockProperties()
        .where((property) => _favoriteIds.contains(property.propertyId))
        .toList();
  }

  @override
  Future<List<PropertyModel>> compareFavorites(List<int> propertyIds) async {
    if (!_gate.isDemoMode) return _live.compareFavorites(propertyIds);
    await demoDelay();
    return mockProperties()
        .where((property) => propertyIds.contains(property.propertyId))
        .toList();
  }
}
