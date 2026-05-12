import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'root_event.dart';
part 'root_state.dart';
part 'root_bloc.freezed.dart';

class RootBloc extends Bloc<RootEvent, RootState> {
  Timer? _timer;
  int _seconds = 0;

  RootBloc() : super(RootState.initial()) {
    on<StartGlobalTimer>(_onStartTimer);
    on<TickEvent>(_onTick);
    on<FiveMinutesPassed>(_onFiveMinutesPassed);
    on<ShowSnackBarEvent>((event, emit) {
      emit(
        state.copyWith(
          snackbarMessage: event.message,
          snackbarId: DateTime.now().millisecondsSinceEpoch,
        ),
      );
    });
  }

  void _onStartTimer(StartGlobalTimer event, Emitter<RootState> emit) {
    if (_timer != null) return; // prevent multiple timer

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!isClosed) {
        add(const RootEvent.tickEvent());
      }
    });
  }

  void _onTick(TickEvent event, Emitter<RootState> emit) {
    _seconds++;
    emit(state.copyWith(
      tick: _seconds,
      showFiveMinutesDialog: false,
    ));

    if (_seconds % 300 == 0) {
      add(const RootEvent.fiveMinutesPassed());
    }
  }

  void _onFiveMinutesPassed(
      FiveMinutesPassed event, Emitter<RootState> emit) {
    emit(state.copyWith(showFiveMinutesDialog: true));
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
