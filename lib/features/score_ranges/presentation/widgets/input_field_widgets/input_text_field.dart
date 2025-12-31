import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../provider/range_providers.dart';

class InputTextField extends ConsumerStatefulWidget {
  const InputTextField({super.key});

  @override
  ConsumerState<InputTextField> createState() => _InputTextFieldState();
}

class _InputTextFieldState extends ConsumerState<InputTextField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final inputValue = ref.watch(inputValueProvider);
    final bounds = ref.watch(rangeBoundsProvider);

    return TextField(
      controller: _controller
        ..text = inputValue
        ..selection = TextSelection.collapsed(offset: inputValue.length),
      onChanged: (value) {
        ref.read(inputValueProvider.notifier).state = value;

        final numValue = double.tryParse(value);
        if (numValue == null) {
          ref.read(inputErrorProvider.notifier).state = null;
          return;
        }

        if (numValue < bounds.min || numValue > bounds.max) {
          ref.read(inputErrorProvider.notifier).state =
              'Value must be between ${bounds.min} and ${bounds.max}';
          return;
        }
        ref.read(inputErrorProvider.notifier).state = null;
        ref.read(selectedValueProvider.notifier).state = numValue;
      },
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
        LengthLimitingTextInputFormatter(6),
      ],
      decoration: InputDecoration(
        labelText: 'Enter value',
        hintText: '${bounds.min.toInt()} - ${bounds.max.toInt()}',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
      textAlign: TextAlign.center,
    );
  }
}
