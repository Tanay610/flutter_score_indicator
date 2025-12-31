import 'package:flutter/material.dart';

import '../../domain/entities/range_entity.dart';

class RangeModel{
  final ValueRange range;
  final String meaning;
  final Color color;

  RangeModel({
    required this.range,
    required this.meaning,
    required this.color,
  });

  factory RangeModel.fromJson(Map<String, dynamic> json) {
    final parts = (json['range'] as String).split('-');
    return RangeModel(
      range: ValueRange(
        start: int.parse(parts[0]),
        end: int.parse(parts[1]),
      ),
      meaning: json['meaning'] ?? '',
      color: _parseColor(json['color'] ?? '#CCCCCC'),
    );
  }

   RangeEntity toEntity() {
    return RangeEntity(
      range: range,
      meaning: meaning,
      color: color,
    );
  }

  static Color _parseColor(String colorHex) {
    try {
      final hex = colorHex.replaceAll('#', '');
      if (hex.length == 6) {
        return Color(int.parse('FF$hex', radix: 16));
      } else if (hex.length == 8) {
        return Color(int.parse(hex, radix: 16));
      }
      return Colors.grey;
    } catch (e) {
      return Colors.grey;
    }
  }

  

}