import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:second_rise/data/repositories/session_repository.dart'
    show SessionRepository;
import 'package:second_rise/domain/domain.dart';

part 'measurement_form_cubit.freezed.dart';
part 'measurement_form_state.dart';

class MeasurementFormCubit extends Cubit<MeasurementFormState> {
  MeasurementFormCubit({
    required SessionRepository repository,
    required String stageId,
  }) : _repository = repository,
       _stageId = stageId,
       super(const MeasurementFormState());

  final SessionRepository _repository;
  final String _stageId;

  void populate(MeasurementData data) => emit(
    state.copyWith(
      segmentId: data.segmentId,
      label: data.label,
      value: data.value,
      unit: data.measurementUnit,
      ingredient: data.loggedIngredient?.value,
    ),
  );

  void labelChanged(String label) => emit(state.copyWith(label: label));

  void valueChanged(String value) => emit(state.copyWith(value: value));

  void unitChanged(MeasurementUnit unit) => emit(state.copyWith(unit: unit));

  void ingredientChanged(CommonIngredient? ingredient) =>
      emit(state.copyWith(ingredient: ingredient));

  Future<void> submit() async {
    emit(state.copyWith(isSubmitting: true, error: null));
    try {
      await _repository.insertOrReplaceSegment(
        stageId: _stageId,
        data: MeasurementData(
          segmentId: state.segmentId,
          stageId: _stageId,
          label: state.label,
          value: state.value,
          measurementUnit: state.unit,
          loggedIngredient: state.ingredient != null
              ? LoggedIngredient(state.ingredient!)
              : null,
        ),
      );
      emit(state.copyWith(isSubmitting: false, isSubmitted: true));
    } on Exception catch (e) {
      emit(state.copyWith(isSubmitting: false, error: e.toString()));
    }
  }

  void reset() => emit(const MeasurementFormState());
}
