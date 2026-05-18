import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:second_rise/data/data.dart';
import 'package:second_rise/domain/domain.dart';

part 'timer_bloc.freezed.dart';
part 'timer_event.dart';
part 'timer_state.dart';

class TimerBloc extends Bloc<TimerEvent, TimerState> {
  TimerBloc({
    required SessionRepository sessionRepository,
    required TimerData timerData,
  }) : _sessionRepository = sessionRepository,
       _timerData = timerData,
       _ticker = const Ticker(),
       super(TimerState.initial(data: timerData)) {
    on<_TimerStarted>(_onStarted);
    on<_TimerTicked>(_onTicked);
    on<_TimerPaused>(_onPaused);
    on<_TimerResumed>(_onResumed);
    on<_TimerReset>(_onReset);
    on<_TimerRemoved>(_onRemoved);
  }

  final SessionRepository _sessionRepository;
  final TimerData _timerData;
  late TimerData? _runningTimer;
  final Ticker _ticker;
  StreamSubscription<int>? _tickerSubscription;

  @override
  Future<void> close() async {
    await _tickerSubscription?.cancel();
    return super.close();
  }

  Future<void> _onStarted(_TimerStarted event, Emitter<TimerState> emit) async {
    _runningTimer = _timerData;
    emit(TimerState.runInProgress(duration: _runningTimer!.duration));
    await _tickerSubscription?.cancel();
    _tickerSubscription = _ticker
        .tick(ticks: _runningTimer!.duration.inSeconds)
        .listen((duration) => add(_TimerTicked(duration: duration)));
  }

  Future<void> _onPaused(_TimerPaused event, Emitter<TimerState> emit) async {
    if (state is TimerRunInProgress) {
      _tickerSubscription?.pause();
      emit(TimerState.runPause(data: _runningTimer!.duration));
    }
  }

  Future<void> _onResumed(_TimerResumed event, Emitter<TimerState> emit) async {
    if (state is TimerRunPause) {
      _tickerSubscription?.resume();
      emit(
        TimerState.runInProgress(duration: _runningTimer!.duration),
      );
    }
  }

  Future<void> _onTicked(_TimerTicked event, Emitter<TimerState> emit) async {
    _runningTimer = _runningTimer!.copyWith(
      duration: Duration(seconds: event.duration),
    );
    emit(
      event.duration > 0
          ? TimerState.runInProgress(
              duration: Duration(seconds: event.duration),
            )
          : const TimerState.runComplete(),
    );
  }

  Future<void> _onReset(_TimerReset event, Emitter<TimerState> emit) async {
    _runningTimer = null;
    await _tickerSubscription?.cancel();
    emit(TimerState.initial(data: _timerData));
  }

  Future<void> _onRemoved(_TimerRemoved event, Emitter<TimerState> emit) async {
    _runningTimer = null;
    await _tickerSubscription?.cancel();
    await _sessionRepository.deleteSegment(segmentId: _timerData.segmentId!);
    emit(const TimerState.removed());
  }
}

class Ticker {
  const Ticker();

  Stream<int> tick({required int ticks}) {
    return Stream.periodic(
      const Duration(seconds: 1),
      (x) => ticks - x - 1,
    ).take(ticks);
  }
}
