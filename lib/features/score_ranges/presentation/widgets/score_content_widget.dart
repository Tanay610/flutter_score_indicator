import 'package:flutter/material.dart';

import '../../domain/entities/range_entity.dart';
import 'input_card_widget.dart';
import 'range_bar_widgets/range_bar_container.dart';

class ScoreContentWidget extends StatelessWidget {
  final List<RangeEntity> ranges;

  const ScoreContentWidget({
    super.key,
    required this.ranges,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const InputCardWidget(),
          const SizedBox(height: 32),
          RangeBarContainer(ranges: ranges),
        ],
      ),
    );
  }
}