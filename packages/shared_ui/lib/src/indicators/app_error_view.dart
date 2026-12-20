import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// Reusable error presentation binding to [AppException].
class AppErrorView extends StatelessWidget {
  const AppErrorView({required this.exception, this.onRetry, super.key});

  final AppException exception;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: AppSpacing.edgeInsetsM,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: AppSpacing.xxl,
              color: Theme.of(context).colorScheme.error,
            ),
            AppSpacing.gapM,
            Text(
              exception.message,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            if (exception.code != null) ...[
              AppSpacing.gapXs,
              Text(
                'ErrorCode: ${exception.code}',
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ],
            if (onRetry != null) ...[
              AppSpacing.gapM,
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
