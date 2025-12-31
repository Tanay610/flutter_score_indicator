import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/themes/app_theme.dart';
import 'features/score_ranges/presentation/page/score_ranges_page.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Score Range Indicator',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const ScoreRangesPage(),
    );
  }
}