import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:second_rise/data/data.dart' show SessionRepository;
import 'package:second_rise/domain/domain.dart';

part 'dashboard_bloc.freezed.dart';
part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {

  DashboardBloc(this._sessionRepository)
    : super(const DashboardState.initial()) {
    on<_Started>((event, emit) async {
      emit(const DashboardState.loading());
      await emit.forEach(
        _sessionRepository.watchSessions(),
        onData: DashboardState.loaded,
        onError: (error, _) => DashboardState.error(error.toString()),
      );
    });
  }
  final SessionRepository _sessionRepository;
}
