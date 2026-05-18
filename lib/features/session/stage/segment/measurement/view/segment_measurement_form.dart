import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_rise/domain/domain.dart';
import 'package:second_rise/features/common/widgets/custom_text_field.dart';
import 'package:second_rise/features/session/stage/segment/measurement/cubit/measurement_form_cubit.dart';
import 'package:second_rise/theme/spacing.dart';

class SegmentMeasurementForm extends StatefulWidget {
  const SegmentMeasurementForm({super.key});

  @override
  State<SegmentMeasurementForm> createState() => _SegmentMeasurementFormState();
}

class _SegmentMeasurementFormState extends State<SegmentMeasurementForm> {
  final _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MeasurementFormCubit, MeasurementFormState>(
      listenWhen: (prev, curr) => prev.isSubmitted != curr.isSubmitted,
      listener: (context, state) {
        if (state.isSubmitted) {
          context.read<MeasurementFormCubit>().reset();
        }
      },
      builder: (context, state) {
        final cubit = context.read<MeasurementFormCubit>();
        return Form(
          key: _formKey,
          autovalidateMode: _autovalidateMode,
          child: Column(
            spacing: Spacing.kElementSpacing,
            children: [
              Wrap(
                spacing: Spacing.kTightSpacing,
                children: CommonIngredient.all().map((entry) {
                  return ChoiceChip(
                    label: Text(entry.label),
                    selected: entry == state.ingredient,
                    showCheckmark: false,
                    onSelected: (selected) {
                      final ingredient = selected ? entry : null;
                      cubit.ingredientChanged(ingredient);
                      if (ingredient != null) {
                        cubit.labelChanged(ingredient.label);
                      }
                    },
                  );
                }).toList(),
              ),
              CustomTextField(
                initialValue: state.label,
                label: 'label',
                onChanged: cubit.labelChanged,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Label required' : null,
              ),
              CustomTextField(
                initialValue: state.value,
                decoration: InputDecoration(
                  labelText: 'Value',
                  border: const OutlineInputBorder(),
                  suffixIcon: PopupMenuButton<MeasurementUnit>(
                    icon: Chip(label: Text(state.unit.symbol)),
                    onSelected: cubit.unitChanged,
                    itemBuilder: (_) => MeasurementUnit.values
                        .map(
                          (e) => PopupMenuItem(
                            value: e,
                            child: Text(e.symbol),
                          ),
                        )
                        .toList(),
                  ),
                ),
                onChanged: cubit.valueChanged,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Value required';
                  if (double.tryParse(v) == null) return 'Must be a number';
                  return null;
                },
                label: 'value',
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
                          setState(() {
                            _formKey.currentState?.reset();
                          });
                        } else {
                          setState(
                            () => _autovalidateMode =
                                AutovalidateMode.onUserInteraction,
                          );
                        }
                      },
                child: state.isSubmitting
                    ? const CircularProgressIndicator.adaptive()
                    : const Text('Log measurement'),
              ),
            ],
          ),
        );
      },
    );
  }
}
