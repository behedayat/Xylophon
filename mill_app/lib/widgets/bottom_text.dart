import 'package:flutter/material.dart';

class BottomText extends StatelessWidget {
  final String leftText;
  final String actionText;
  final VoidCallback onTap;

  const BottomText({
    super.key,
    required this.leftText,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colorScheme = theme.colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          leftText,
          style: textTheme.bodyMedium?.copyWith(
            color: theme.brightness == Brightness.dark
                ? Colors.white.withOpacity(0.6)
                : Colors.black.withOpacity(0.4),
          ),
        ),

        const SizedBox(width: 4),

        GestureDetector(
          onTap: onTap,
          child: Text(
            actionText,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.secondary,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}