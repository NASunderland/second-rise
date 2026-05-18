import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_rise/features/common/widgets/custom_text_field.dart';
import 'package:second_rise/features/session/stage/segment/note/cubit/note_form_cubit.dart'
    show NoteFormCubit, NoteFormState;
import 'package:second_rise/theme/spacing.dart';

class SegmentNoteForm extends StatefulWidget {
  const SegmentNoteForm({super.key});

  @override
  State<SegmentNoteForm> createState() => _SegmentNoteFormState();
}

class _SegmentNoteFormState extends State<SegmentNoteForm> {
  final _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NoteFormCubit, NoteFormState>(
      listenWhen: (prev, curr) => prev.isSubmitted != curr.isSubmitted,
      listener: (context, state) {
        if (state.isSubmitted) context.read<NoteFormCubit>().reset();
      },
      builder: (context, state) {
        final cubit = context.read<NoteFormCubit>();
        return Form(
          key: _formKey,
          autovalidateMode: _autovalidateMode,
          child: Column(
            spacing: Spacing.kElementSpacing,
            children: [
              CustomTextField(
                initialValue: state.label,
                label: 'label',
                onChanged: cubit.labelChanged,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Label required' : null,
              ),
              TextFormField(
                initialValue: state.value,
                decoration: const InputDecoration(
                  labelText: 'Notes',
                  border: OutlineInputBorder(),
                ),
                onChanged: cubit.valueChanged,
                minLines: 1,
                maxLines: 20,
                keyboardType: TextInputType.multiline,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Empty note!' : null,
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
                    : const Text('Add note'),
              ),
            ],
          ),
        );
      },
    );
  }
}
