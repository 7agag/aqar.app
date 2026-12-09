import 'package:flutter_bloc/flutter_bloc.dart';

import 'demo_mode_event.dart';
import 'demo_mode_gate.dart';
import 'demo_mode_state.dart';

/// Reactive, app-wide switch between the Live API and Mock Data.
///
/// Demo mode is intentionally **not** persisted: every cold start begins in
/// Live mode so a production build can never accidentally boot into mock data.
class DemoModeBloc extends Bloc<DemoModeEvent, DemoModeState>
    implements DemoModeGate {
  /// Backing flag for the synchronous [DemoModeGate.isDemoMode] getter.
  ///
  /// The BLoC state is updated through events, which are delivered on a later
  /// microtask. Data sources need the flag *immediately* (the demo login
  /// dispatches its request in the same frame), so the gate reads this field
  /// while the state stays the single source of truth for the UI.
  bool _enabled = false;

  DemoModeBloc() : super(const DemoModeState()) {
    on<SetDemoMode>((event, emit) {
      _enabled = event.enabled;
      if (state.isDemoMode != event.enabled) {
        emit(DemoModeState(isDemoMode: event.enabled));
      }
    });
    on<ToggleDemoMode>((event, emit) {
      _enabled = !_enabled;
      emit(DemoModeState(isDemoMode: _enabled));
    });
  }

  @override
  bool get isDemoMode => _enabled;

  /// Synchronous entry point used by UI widgets.
  ///
  /// Using this instead of `add(...)` alone guarantees the flag has flipped
  /// before the next data request is dispatched (e.g. the one-tap demo login).
  void setEnabled(bool enabled) {
    if (_enabled == enabled) return;
    _enabled = enabled;
    add(SetDemoMode(enabled));
  }

  void toggle() => setEnabled(!_enabled);
}
