import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/entities/range_entity.dart';
import '../../provider/range_providers.dart';
import 'range_bar_widget.dart';

class RangeBarContainer extends ConsumerWidget {
  final List<RangeEntity> ranges;

  const RangeBarContainer({super.key, required this.ranges});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedValue = ref.watch(selectedValueProvider);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: RangeBarWidget(ranges: ranges, currentValue: selectedValue),
      ),
    );
  }
}
