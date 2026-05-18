import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.initialValue,
    required this.onChanged,
    required this.label,
    this.validator,
    this.decoration,
    this.textInputType,
    this.labelController,
  });

  final TextEditingController? labelController;
  final String initialValue;
  final ValueChanged<String> onChanged;
  final String label;
  final FormFieldValidator<String>? validator;
  final InputDecoration? decoration;
  final TextInputType? textInputType;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        widget.labelController ??
        TextEditingController(text: widget.initialValue);
  }

  @override
  void didUpdateWidget(CustomTextField old) {
    super.didUpdateWidget(old);
    if (old.initialValue != widget.initialValue) {
      _controller.text = widget.initialValue;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _controller,
      decoration:
          widget.decoration ??
          InputDecoration(
            labelText: widget.label,
            border: const OutlineInputBorder(),
          ),
      onChanged: widget.onChanged,
      validator: widget.validator,
      keyboardType: widget.textInputType,
    );
  }
}
