part of 'root_bloc.dart';

@freezed
abstract class RootState with _$RootState {
  const RootState._();

  const factory RootState({
    required int tick,
    required bool showFiveMinutesDialog,
    String? snackbarMessage,
    required int snackbarId,
  }) = _RootState;

  factory RootState.initial() => const RootState(
        tick: 0,
        showFiveMinutesDialog: false,
        snackbarMessage: null,
        snackbarId: 0,
      );
}