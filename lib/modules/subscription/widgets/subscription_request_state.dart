import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class SubscriptionRequestState extends StatelessWidget {
  const SubscriptionRequestState({
    super.key,
    required this.isLoading,
    required this.message,
    required this.onRetry,
    this.darkBackground = false,
  });

  final bool isLoading;
  final String? message;
  final VoidCallback onRetry;
  final bool darkBackground;

  @override
  Widget build(BuildContext context) {
    final color = darkBackground ? AppColors.white : AppColors.ink;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: isLoading
            ? CircularProgressIndicator(color: color)
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    message ?? 'Could not load subscription information.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: color),
                  ),
                  const SizedBox(height: 12),
                  TextButton(onPressed: onRetry, child: const Text('Retry')),
                ],
              ),
      ),
    );
  }
}
