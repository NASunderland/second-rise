part of 'session_bloc.dart';

@freezed
sealed class SessionState with _$SessionState {
  const factory SessionState.initial() = _Initial;

  const factory SessionState.loading() = _Loading;

  const factory SessionState.loaded(
    SessionWithStages session
  ) = SessionStateLoaded;

  const factory SessionState.error(String message) = _Error;
}
