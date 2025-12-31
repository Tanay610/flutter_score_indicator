import 'package:flutter/material.dart';

import 'input_field_widgets/numeric_input_field.dart';
import 'value_display_widget.dart';

class InputCardWidget extends StatelessWidget {
  const InputCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text(
              'Enter Score Value',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),
            const NumericInputField(),
            const SizedBox(height: 32),
            const ValueDisplayWidget(),
          ],
        ),
      ),
    );
  }
}