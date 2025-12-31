import 'package:flutter/material.dart';

class ErrorView extends StatelessWidget {
  final Object error;
  final VoidCallback? onRetry;

  const ErrorView({
    super.key,
    required this.error,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              color: Colors.red,
              size: 64,
            ),
            const SizedBox(height: 16),
            Text(
              'Error Loading Data',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              _getErrorMessage(error),
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _getErrorMessage(Object error) {
    final errorString = error.toString();
    
    if (errorString.contains('timed out')) {
      return 'Request timed out. Please check your internet connection and try again.';
    } else if (errorString.contains('401') || errorString.contains('Unauthorized')) {
      return 'Authentication failed. Invalid access token.';
    } else if (errorString.contains('500') || errorString.contains('Server error')) {
      return 'Server error (500). The service is temporarily unavailable.';
    } else if (errorString.contains('404')) {
      return 'API endpoint not found. Please contact support.';
    } else if (errorString.contains('Network')) {
      return 'Network error. Please check your internet connection.';
    } else if (errorString.contains('Failed to fetch ranges')) {
      return 'Failed to fetch test ranges. ${errorString.split(':').last.trim()}';
    } else {
      return 'Error: $errorString';
    }
  }
}