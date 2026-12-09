import '../../core/demo_mode/demo_mode_gate.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/models/user_model.dart';
import '../builders/account_mocks.dart';
import '../demo_delay.dart';

/// Wraps the real auth data source and returns demo data when demo mode is on.
class MockAuthRemoteDataSource implements AuthRemoteDataSource {
  final AuthRemoteDataSource _live;
  final DemoModeGate _gate;

  const MockAuthRemoteDataSource({
    required AuthRemoteDataSource live,
    required DemoModeGate gate,
  })  : _live = live,
        _gate = gate;

  @override
  Future<String> login({
    required String email,
    required String password,
  }) async {
    if (!_gate.isDemoMode) {
      return _live.login(email: email, password: password);
    }
    await demoDelay();
    return kDemoAuthToken;
  }

  @override
  Future<String> register({
    required String firstName,
    required String secondName,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    if (!_gate.isDemoMode) {
      return _live.register(
        firstName: firstName,
        secondName: secondName,
        email: email,
        password: password,
        confirmPassword: confirmPassword,
      );
    }
    await demoDelay();
    return 'Demo account registered. Please sign in.';
  }

  @override
  Future<UserModel> getProfile() async {
    if (!_gate.isDemoMode) return _live.getProfile();
    await demoDelay();
    return mockUser();
  }

  @override
  Future<void> logout() async {
    if (!_gate.isDemoMode) return _live.logout();
    await demoDelay();
  }

  @override
  Future<void> verifyOtp({required String email, required String otp}) async {
    if (!_gate.isDemoMode) return _live.verifyOtp(email: email, otp: otp);
    await demoDelay();
  }

  @override
  Future<void> requestOtp({required String email}) async {
    if (!_gate.isDemoMode) return _live.requestOtp(email: email);
    await demoDelay();
  }

  @override
  Future<void> requestPasswordReset({required String email}) async {
    if (!_gate.isDemoMode) {
      return _live.requestPasswordReset(email: email);
    }
    await demoDelay();
  }

  @override
  Future<void> verifyResetToken({required String token}) async {
    if (!_gate.isDemoMode) return _live.verifyResetToken(token: token);
    await demoDelay();
  }

  @override
  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    if (!_gate.isDemoMode) {
      return _live.resetPassword(token: token, newPassword: newPassword);
    }
    await demoDelay();
  }

  @override
  Future<UserModel> updateProfile({
    String? firstName,
    String? secondName,
    String? email,
  }) async {
    if (!_gate.isDemoMode) {
      return _live.updateProfile(
        firstName: firstName,
        secondName: secondName,
        email: email,
      );
    }
    await demoDelay();
    return mockUser(
      firstName: firstName,
      secondName: secondName,
      email: email,
    );
  }

  @override
  Future<void> changePassword(String newPassword) async {
    if (!_gate.isDemoMode) return _live.changePassword(newPassword);
    await demoDelay();
  }
}
