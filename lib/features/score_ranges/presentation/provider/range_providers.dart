import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../data/datasources/range_api_service.dart';
import '../../data/repository/range_repository_impl.dart';
import '../../domain/entities/range_entity.dart';
import '../../domain/repository/range_repository.dart';

final httpClientProvider = Provider<http.Client>((ref) {
  return http.Client();
});

final rangeApiServiceProvider = Provider<RangeApiService>((ref) {
  final httpClient = ref.watch(httpClientProvider);
  return RangeApiServiceImpl(httpClient: httpClient);
});

final rangeRepositoryProvider = Provider<RangeRepository>((ref) {
  return RangeRepositoryImpl(apiService: ref.read(rangeApiServiceProvider));
});

final rangesProvider = FutureProvider<List<RangeEntity>>((ref) async {
  final repo = ref.read(rangeRepositoryProvider);
  return repo.fetchRanges();
});

final selectedValueProvider = StateProvider<double>((ref) => 50.0);

final inputValueProvider = StateProvider<String>((ref) => '50');

final inputErrorProvider = StateProvider<String?>((ref) => null);

final currentRangeProvider = Provider<RangeEntity?>((ref) {
  final ranges = ref.watch(rangesProvider).valueOrNull ?? [];
  final value = ref.watch(selectedValueProvider);

  for (final range in ranges) {
    if (range.contains(value)) {
      return range;
    }
  }

  return null;
});

final rangeBoundsProvider = Provider<({double min, double max})>((ref) {
  final ranges = ref.watch(rangesProvider).valueOrNull;

  if (ranges == null || ranges.isEmpty) {
    return (min: 0, max: 0);
  }

  final min = ranges.map((e) => e.minValue).reduce((a, b) => a < b ? a : b);
  final max = ranges.map((e) => e.maxValue).reduce((a, b) => a > b ? a : b);

  return (min: min, max: max);
});
