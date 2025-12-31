import 'dart:developer' as dev;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../provider/range_providers.dart';
import '../widgets/score_content_widget.dart';

class ScoreRangesPage extends ConsumerWidget {
  const ScoreRangesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rangesAsync = ref.watch(rangesProvider);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Score Range Indicator'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: rangesAsync.when(
        data: (ranges) => SingleChildScrollView(child: ScoreContentWidget(ranges: ranges)),
        loading: () => const LoadingView(),
        error: (error, stack) => ErrorView(
          error: error,
          onRetry: () {
            ref.invalidate(rangesProvider);
          },
        ),
      ),
    );
  }
}