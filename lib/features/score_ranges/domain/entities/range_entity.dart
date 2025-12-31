import 'package:flutter/material.dart';

class RangeEntity {
  final ValueRange range;
  final String meaning;
  final Color color;

  const RangeEntity({
    required this.range,
    required this.meaning,
    required this.color,
  });

  double get minValue => range.start.toDouble();
  double get maxValue => range.end.toDouble();
  String get label => meaning;
  
  bool contains(num value) {
    return value >= minValue && value <= maxValue;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is RangeEntity &&
        other.minValue == minValue &&
        other.maxValue == maxValue &&
        other.label == label &&
        other.color == color;
  }
  
  @override
  int get hashCode {
    return minValue.hashCode ^
        maxValue.hashCode ^
        label.hashCode ^
        color.hashCode;
  }
}

class ValueRange {
  final int start;
  final int end;

  const ValueRange({
    required this.start,
    required this.end,
  });

  bool contains(int value) {
    return value >= start && value <= end;
  }
}
