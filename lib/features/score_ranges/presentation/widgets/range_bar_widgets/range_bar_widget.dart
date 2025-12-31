import 'package:flutter/material.dart';

import '../../../domain/entities/range_entity.dart';

class RangeBarWidget extends StatelessWidget {
  final List<RangeEntity> ranges;
  final double currentValue;
  final double height;
  final double borderRadius;
  final bool showLabels;
  final bool showMarkers;

  const RangeBarWidget({
    super.key,
    required this.ranges,
    required this.currentValue,
    this.height = 50,
    this.borderRadius = 25,
    this.showLabels = true,
    this.showMarkers = true,
  });

  @override
  Widget build(BuildContext context) {
    if (ranges.isEmpty) {
      return const SizedBox.shrink();
    }

    final totalRange = _getTotalRange();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showMarkers) _buildZigzagMarkersWithBar(totalRange),
        if (showLabels) ...[const SizedBox(height: 16), _buildLegend()],
      ],
    );
  }

  double _getTotalRange() {
    return ranges.last.maxValue - ranges.first.minValue;
  }

  Widget _buildBar() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Row(
        children: ranges.map((range) {
          final flex = (range.maxValue - range.minValue).round();
          return Expanded(
            flex: flex,
            child: Container(height: height, color: range.color),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildIndicator(double totalRange) {
    final normalizedValue = (currentValue - ranges.first.minValue) / totalRange;
    final position = normalizedValue.clamp(0.0, 1.0);

    return LayoutBuilder(
      builder: (context, constraints) {
        final indicatorX = position * constraints.maxWidth;

        return Stack(
          children: [
            Positioned(
              left: indicatorX - 1,
              top: 0,
              child: Container(width: 2, height: height, color: Colors.black87),
            ),
            Positioned(
              left: indicatorX - 8,
              top: height + 2,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white70,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 2,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.arrow_upward_outlined,
                  color: Colors.black87,
                  size: 16,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildZigzagMarkersWithBar(double totalRange) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        return SizedBox(
          height: height + 40,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                top: 0,
                child: Text(
                  ranges.first.minValue.toStringAsFixed(0),
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              ...ranges.asMap().entries.where((e) => e.key > 0).map((entry) {
                final index = entry.key;
                final range = entry.value;
                final position =
                    ((range.minValue - ranges.first.minValue) / totalRange) *
                    width;
                final isEven = index % 2 == 0;

                return Positioned(
                  left: position - 12,
                  top: isEven ? 0 : null,
                  bottom: isEven ? null : 0,
                  child: Text(
                    range.minValue.toStringAsFixed(0),
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w500,
                      color: isEven ? Colors.black87 : Colors.black54,
                    ),
                    textAlign: TextAlign.center,
                  ),
                );
              }),
              Positioned(
                right: 0,
                top: ranges.length % 2 == 0 ? 0 : null,
                bottom: ranges.length % 2 == 1 ? 0 : null,
                child: Text(
                  ranges.last.maxValue.toStringAsFixed(0),
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Positioned(
                top: 20,
                left: 0,
                right: 0,
                height: height,
                child: _buildBar(),
              ),
              Positioned(
                top: 20,
                left: 0,
                right: 0,
                height: height + 20,
                child: _buildIndicator(totalRange),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLegend() {
    return Wrap(
      spacing: 12,
      runSpacing: 10,
      children: ranges.map((range) {
        return Flexible(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: range.color,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  '${range.label} (${range.minValue.toStringAsFixed(0)}-${range.maxValue.toStringAsFixed(0)})',
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
