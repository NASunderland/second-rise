import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:second_rise/data/repositories/session_repository.dart'
    show SessionRepository;
import 'package:second_rise/domain/domain.dart';

part 'stage_bloc.freezed.dart';
part 'stage_event.dart';
part 'stage_state.dart';

class StageBloc extends Bloc<StageEvent, StageState> {
  StageBloc({
    required SessionRepository repository,
    required String stageId,
  }) : _repository = repository,
       _stageId = stageId,
       super(const StageState.loading()) {
    on<_Started>(_onStarted);
    on<_SegmentSelected>(
      (event, emit) => emit(
        state.mapOrNull(
              loaded: (s) => s.copyWith(
                selected: SelectedSegment(event.segment),
              ),
            ) ??
            state,
      ),
    );
    on<_SelectionCleared>(
      (event, emit) => emit(
        state.mapOrNull(loaded: (s) => s.copyWith(selected: null)) ?? state,
      ),
    );
    on<_SegmentDeleted>(_onSegmentDeleted);
    add(const StageEvent.started());
  }

  final SessionRepository _repository;
  final String _stageId;

  Future<void> _onStarted(_Started event, Emitter<StageState> emit) =>
      emit.forEach(
        _repository.watchSegmentsForStage(_stageId),
        onData: (segments) =>
            state.mapOrNull(
              loaded: (s) =>
                  s.copyWith(segments: segments), // preserve selected
            ) ??
            StageState.loaded(segments: segments),
        onError: (e, _) => StageState.error(e.toString()),
      );

  Future<void> _onSegmentDeleted(
    _SegmentDeleted event,
    Emitter<StageState> emit,
  ) async {
    try {
      await _repository.deleteSegment(segmentId: event.segmentId);
    } on Exception catch (e) {
      emit(StageState.error(e.toString()));
    }
  }
}
