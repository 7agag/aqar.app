abstract class DemoModeEvent {
  const DemoModeEvent();
}

/// Explicitly enable or disable demo mode.
class SetDemoMode extends DemoModeEvent {
  final bool enabled;
  const SetDemoMode(this.enabled);
}

/// Flip between Live API and Mock Data.
class ToggleDemoMode extends DemoModeEvent {
  const ToggleDemoMode();
}
