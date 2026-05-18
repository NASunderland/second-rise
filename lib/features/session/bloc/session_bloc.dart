import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:second_rise/data/data.dart' show SessionRepository;
import 'package:second_rise/domain/models/session/session_with_stages.dart';

part 'session_bloc.freezed.dart';
part 'session_event.dart';
part 'session_state.dart';

class SessionBloc extends Bloc<SessionEvent, SessionState> {
  SessionBloc(this._repository) : super(const SessionState.initial()) {
    on<_WatchSession>(_onWatchSession);
    on<_CompleteStage>((event, emit) async {
      try {
        await _repository.completeStage(event.id);
      } on Exception catch (e) {
        emit(SessionState.error(e.toString()));
      }
    });
    on<_RollbackStage>((event, emit) async {
      await state.mapOrNull(
        loaded: (s) async {
          try {
            await _repository.rollbackToPreviousStageForSession(s.session.id);
          } on Exception catch (e) {
            emit(SessionState.error(e.toString()));
          }
        },
      );
    });
  }

  final SessionRepository _repository;

  Future<void> _onWatchSession(
    _WatchSession event,
    Emitter<SessionState> emit,
  ) async {
    emit(const SessionState.loading());
    await emit.forEach(
      _repository.watchSessionStructure(event.id),
      onData: SessionState.loaded,
      onError: (e, _) => SessionState.error(e.toString()),
    );
  }
}
