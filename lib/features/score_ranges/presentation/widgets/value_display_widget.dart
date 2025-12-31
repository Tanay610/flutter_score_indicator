import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/range_providers.dart';

class ValueDisplayWidget extends ConsumerWidget {
  const ValueDisplayWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedValue = ref.watch(selectedValueProvider);
    final currentRange = ref.watch(currentRangeProvider);

    return Column(
      children: [
        Text(
          'Current Value: ${selectedValue.toStringAsFixed(1)}',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: currentRange?.color ?? Colors.black,
          ),
        ),
        if (currentRange != null) ...[
          const SizedBox(height: 8),
          Text(
            'Status: ${currentRange.label}',
            style: TextStyle(
              fontSize: 16,
              color: currentRange.color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }
}