/// Read-only gate consumed by data sources and the Dio interceptor.
///
/// Kept separate from the BLoC so the data layer does not depend on
/// `flutter_bloc`, and so it can be easily faked in tests.
abstract class DemoModeGate {
  bool get isDemoMode;
}

/// Token written by the demo login.
///
/// Anything else in the app treats it exactly like a normal access token, but
/// it is never persisted across launches: `CheckAuthStatus` deletes it and
/// signs the user out whenever demo mode is not active.
const String kDemoAuthToken = 'demo_token';
