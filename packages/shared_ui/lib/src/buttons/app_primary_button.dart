import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// Standard primary action button.
class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    required this.text,
    this.onPressed,
    this.isLoading = false,
    super.key,
  });

  /// The text label displayed.
  final String text;

  /// Callback triggered on tap. If null, the button is disabled.
  final VoidCallback? onPressed;

  /// If true, displays a loading spinner instead of text.
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      child: isLoading
          ? const SizedBox(
              height: AppSpacing.l,
              width: AppSpacing.l,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(text),
    );
  }
}
