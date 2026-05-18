part of 'dashboard_bloc.dart';

@freezed
class DashboardState with _$DashboardState {
  const factory DashboardState.initial() = _Initial;
  const factory DashboardState.loaded(List<Session> sessions) = _Loaded;
  const factory DashboardState.error(String message) = _Error;
  const factory DashboardState.loading() = _Loading;
}
