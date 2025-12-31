import 'package:flutter/material.dart';

import 'input_text_field.dart';
import 'input_validation_widget.dart';

class NumericInputField extends StatelessWidget {
  const NumericInputField({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const InputTextField(),
        const InputValidationWidget(),
      ],
    );
  }
}