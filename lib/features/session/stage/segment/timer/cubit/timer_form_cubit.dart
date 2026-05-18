import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:second_rise/data/repositories/session_repository.dart'
    show SessionRepository;
import 'package:second_rise/domain/models/session/segment_data.dart'
    show TimerData;

part 'timer_form_cubit.freezed.dart';
part 'timer_form_state.dart';

class TimerFormCubit extends Cubit<TimerFormState> {
  TimerFormCubit({
    required SessionRepository repository,
    required String stageId,
  }) : _repository = repository,
       _stageId = stageId,
       super(const TimerFormState());

  final SessionRepository _repository;
  final String _stageId;
  Timer? _timer;

  void populate(TimerData data) => emit(
    state.copyWith(
      segmentId: data.segmentId,
      label: data.label,
      duration: data.duration,
    ),
  );

  void labelChanged(String label) => emit(state.copyWith(label: label));

  void durationChanged(Duration duration) =>
      emit(state.copyWith(duration: duration));

  void start() {
    if (state.isRunning) return;
    emit(state.copyWith(isRunning: true));
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      emit(
        state.copyWith(duration: state.duration + const Duration(seconds: 1)),
      );
    });
  }

  void stop() {
    _timer?.cancel();
    emit(state.copyWith(isRunning: false));
  }

  void reset() {
    _timer?.cancel();
    emit(const TimerFormState());
  }

  Future<void> submit() async {
    stop();
    emit(state.copyWith(isSubmitting: true, error: null));
    try {
      await _repository.insertOrReplaceSegment(
        stageId: _stageId,
        data: TimerData(
          segmentId: state.segmentId,
          stageId: _stageId,
          label: state.label,
          duration: state.duration,
        ),
      );
      emit(state.copyWith(isSubmitting: false, isSubmitted: true));
    } on Exception catch (e) {
      emit(state.copyWith(isSubmitting: false, error: e.toString()));
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
