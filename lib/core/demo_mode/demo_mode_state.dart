import 'package:equatable/equatable.dart';

/// Global state for the Demo / Mock Data mode.
///
/// `isDemoMode == false` means the app talks to the real backend.
/// `isDemoMode == true` means every data source returns local mock data.
class DemoModeState extends Equatable {
  final bool isDemoMode;

  const DemoModeState({this.isDemoMode = false});

  DemoModeState copyWith({bool? isDemoMode}) =>
      DemoModeState(isDemoMode: isDemoMode ?? this.isDemoMode);

  @override
  List<Object?> get props => [isDemoMode];
}
