import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_rise/domain/domain.dart';
import 'package:second_rise/features/session/session.dart';
import 'package:second_rise/features/session/stage/bloc/stage_bloc.dart';
import 'package:second_rise/features/session/stage/segment/measurement/cubit/measurement_form_cubit.dart';
import 'package:second_rise/features/session/stage/segment/note/cubit/note_form_cubit.dart';
import 'package:second_rise/features/session/stage/segment/timer/cubit/timer_form_cubit.dart';
import 'package:second_rise/theme/spacing.dart' show Spacing;

class SegmentView extends StatefulWidget {
  const SegmentView({super.key});

  @override
  State<SegmentView> createState() => _SegmentViewState();
}

class _SegmentViewState extends State<SegmentView> {
  SegmentType _activeType = SegmentType.measurement;

  void _onSegmentSelected(BuildContext context, SegmentData segment) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      switch (segment) {
        case MeasurementData():
          setState(() => _activeType = SegmentType.measurement);
          context.read<MeasurementFormCubit>().populate(segment);
        case TimerData():
          setState(() => _activeType = SegmentType.timer);
          context.read<TimerFormCubit>().populate(segment);
        case NoteData():
          setState(() => _activeType = SegmentType.note);
          context.read<NoteFormCubit>().populate(segment);
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return BlocListener<StageBloc, StageState>(
      listenWhen: (prev, curr) =>
          prev.mapOrNull(loaded: (s) => s.selected) !=
          curr.mapOrNull(loaded: (s) => s.selected),
      listener: (context, state) {
        state.mapOrNull(
          loaded: (s) {
            if (s.selected != null) {
              _onSegmentSelected(context, s.selected!.value);
            }
          },
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            spacing: Spacing.kElementSpacing,
            children: [
              SegmentedButton<SegmentType>(
                segments: const [
                  ButtonSegment(
                    value: SegmentType.measurement,
                    label: Text('Log'),
                  ),
                  ButtonSegment(
                    value: SegmentType.timer,
                    label: Text('Timer'),
                  ),
                  ButtonSegment(
                    value: SegmentType.note,
                    label: Text('Note'),
                  ),
                ],
                selected: {_activeType},
                onSelectionChanged: (selection) =>
                    setState(() => _activeType = selection.first),
              ),
              switch (_activeType) {
                SegmentType.measurement => const SegmentMeasurementForm(),
                SegmentType.timer => const SegmentTimerForm(),
                SegmentType.note => const SegmentNoteForm(),
              },
            ],
          ),
        ),
      ),
    );
  }
}
