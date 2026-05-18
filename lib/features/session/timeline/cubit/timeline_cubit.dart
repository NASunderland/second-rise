import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:second_rise/data/data.dart' show SessionRepository;
import 'package:second_rise/domain/domain.dart';
import 'package:second_rise/features/session/timeline/cubit/timeline_state.dart';

class TimelineCubit extends Cubit<TimelineState> {
  StreamSubscription<List<SessionEvent>>? _sub;

  TimelineCubit({
    required String sessionId,
    required SessionRepository repository,
  }) : super(TimelineState.loading()) {
    _sub = repository
        .watchSessionEvents(sessionId: sessionId)
        .listen((events) {
      debugPrint('[Cubit init] event lengths:${events.length}');

      emit(TimelineState.loaded(events: events));
      });
  }

@override
Future<void> close() async {
  await _sub?.cancel();
  return super.close();
}}
