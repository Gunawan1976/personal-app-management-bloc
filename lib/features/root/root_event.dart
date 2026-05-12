part of 'root_bloc.dart';

@freezed
abstract class RootEvent with _$RootEvent {
  const factory RootEvent.startGlobalTimer() = StartGlobalTimer;
  const factory RootEvent.tickEvent() = TickEvent;
  const factory RootEvent.fiveMinutesPassed() = FiveMinutesPassed;
  const factory RootEvent.showSnackBarEvent(String message) = ShowSnackBarEvent;
}
