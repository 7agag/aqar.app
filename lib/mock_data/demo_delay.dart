/// Simulated network latency so loading / skeleton states are visible while
/// browsing the demo.
const Duration kDemoLatency = Duration(milliseconds: 300);

Future<void> demoDelay([Duration latency = kDemoLatency]) =>
    Future<void>.delayed(latency);
