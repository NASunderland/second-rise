import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_rise/features/common/widgets/custom_text_field.dart';
import 'package:second_rise/features/session/bloc/session_bloc.dart';
import 'package:second_rise/features/session/stage/segment/timer/cubit/timer_form_cubit.dart';
import 'package:second_rise/theme/spacing.dart';

class SegmentTimerForm extends StatefulWidget {
  const SegmentTimerForm({super.key});

  @override
  State<SegmentTimerForm> createState() => _SegmentTimerFormState();
}

class _SegmentTimerFormState extends State<SegmentTimerForm> {
  bool _showPicker = false;
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _labelController;

  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  @override
  void initState() {
    super.initState();

    _labelController = TextEditingController(
      text: context.read<TimerFormCubit>().state.label,
    );
  }

  @override
  void dispose() {
    // _labelController.dispose();
    super.dispose();
  }

  Widget _buildTimeBox(BuildContext context, String value, String suffix) {
    return InkWell(
      onTap: () => setState(() => _showPicker = !_showPicker),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: Theme.of(context).colorScheme.outline),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Text(
              value.isEmpty ? '0' : value,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(suffix),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TimerFormCubit, TimerFormState>(
      listenWhen: (prev, curr) => prev.isSubmitted != curr.isSubmitted,
      listener: (context, state) {
        if (state.isSubmitted) {
          context.read<TimerFormCubit>().reset();
          _labelController.clear();
        }
      },
      builder: (context, state) {
        final cubit = context.read<TimerFormCubit>();
        final hours = state.duration.inHours;
        final minutes = state.duration.inMinutes.remainder(60);

        return Form(
          key: _formKey,
          autovalidateMode: _autovalidateMode,
          child: Column(
            spacing: Spacing.kElementSpacing,
            children: [
              CustomTextField(
                initialValue: state.label,
                labelController: _labelController,
                label: 'label',
                onChanged: cubit.labelChanged,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Label required' : null,
              ),
              // Preset durations from stage template
              BlocSelector<SessionBloc, SessionState, List<Duration>?>(
                selector: (state) => state.mapOrNull(
                  loaded: (s) => s.session.featuredStage?.value.durations,
                ),
                builder: (context, durations) {
                  if (durations == null || durations.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  return SizedBox(
                    height: 60,
                    child: Wrap(
                      spacing: 8,
                      children: durations.map((entry) {
                        final h = entry.inHours;
                        final m = entry.inMinutes.remainder(60);
                        var label = '';
                        if (h > 0 && m > 0) label = '${h}h ${m}m';
                        if (h < 1 && m > 0) label = '${m}m';
                        if (h > 0 && m < 1) label = '${h}h';

                        return ChoiceChip(
                          label: Text(label),
                          selected: state.duration == entry,
                          onSelected: (selected) {
                            cubit.durationChanged(
                              selected ? entry : Duration.zero,
                            );
                            if (selected) setState(() => _showPicker = false);
                          },
                        );
                      }).toList(),
                    ),
                  );
                },
              ),
              // h:m display
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildTimeBox(context, hours.toString(), 'h'),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      ':',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  _buildTimeBox(context, minutes.toString(), 'm'),
                ],
              ),
              if (_showPicker)
                SizedBox(
                  height: 150,
                  child: Row(
                    children: [
                      Expanded(
                        child: ListWheelScrollView.useDelegate(
                          itemExtent: 36,
                          onSelectedItemChanged: (h) => cubit.durationChanged(
                            Duration(hours: h, minutes: minutes),
                          ),
                          childDelegate: ListWheelChildBuilderDelegate(
                            childCount: 24,
                            builder: (_, i) => Center(child: Text('$i')),
                          ),
                        ),
                      ),
                      Expanded(
                        child: ListWheelScrollView.useDelegate(
                          itemExtent: 36,
                          onSelectedItemChanged: (m) => cubit.durationChanged(
                            Duration(hours: hours, minutes: m),
                          ),
                          childDelegate: ListWheelChildBuilderDelegate(
                            childCount: 60,
                            builder: (_, i) => Center(child: Text('$i')),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              if (state.error != null)
                Text(
                  state.error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              OutlinedButton(
                onPressed: state.isSubmitting
                    ? null
                    : () async {
                        if (_formKey.currentState?.validate() ?? false) {
                          await cubit.submit();
                        } else {
                          setState(
                            () => _autovalidateMode =
                                AutovalidateMode.onUserInteraction,
                          );
                        }
                      },
                child: state.isSubmitting
                    ? const CircularProgressIndicator.adaptive()
                    : const Text('Set timer'),
              ),
            ],
          ),
        );
      },
    );
  }
}
