import 'package:flutter/widgets.dart';

class FieldController {
  FieldController({String? initial, VoidCallback? onChanged})
    : text = TextEditingController(text: initial),
      focus = FocusNode() {
    if (onChanged != null) {
      text.addListener(onChanged);
    }
  }

  final TextEditingController text;
  final FocusNode focus;

  String get value => text.text.trim();

  void addListener(VoidCallback listener) => text.addListener(listener);

  void dispose() {
    text.dispose();
    focus.dispose();
  }
}
