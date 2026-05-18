import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:second_rise/data/repositories/session_repository.dart' show SessionRepository;
import 'package:second_rise/domain/models/session/segment_data.dart' show NoteData;

part 'note_form_state.dart';
part 'note_form_cubit.freezed.dart';

class NoteFormCubit extends Cubit<NoteFormState> {
  NoteFormCubit({
    required SessionRepository repository,
    required String stageId,
  })  : _repository = repository,
        _stageId = stageId,
        super(const NoteFormState());

  final SessionRepository _repository;
  final String _stageId;

  void populate(NoteData data) => emit(state.copyWith(
    segmentId: data.segmentId,
    label: data.label,
    value: data.value,
  ));

  void labelChanged(String label) => emit(state.copyWith(label: label));
  void valueChanged(String value) => emit(state.copyWith(value: value));

  Future<void> submit() async {
    emit(state.copyWith(isSubmitting: true, error: null));
    try {
      await _repository.insertOrReplaceSegment(
        stageId: _stageId,
        data: NoteData(
          segmentId: state.segmentId,
          stageId: _stageId,
          label: state.label,
          value: state.value,
        ),
      );
      emit(state.copyWith(isSubmitting: false, isSubmitted: true));
    } on Exception catch (e) {
      emit(state.copyWith(isSubmitting: false, error: e.toString()));
    }
  }

  void reset() => emit(const NoteFormState());
}
