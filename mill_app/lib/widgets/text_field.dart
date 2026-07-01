import 'package:flutter/material.dart';
import '../core/constant/constant.dart';

class PremiumTextField extends StatelessWidget {
  final String hint;
  final IconData icon;
  final bool isPassword;
  final ValueChanged<String>? onChanged;
  final String? Function(String?)? validator;
  final AutovalidateMode? autovalidateMode;
  final TextEditingController? controller;

  const PremiumTextField({
    super.key,
    required this.hint,
    required this.icon,
    this.isPassword = false,
    this.onChanged,
    this.validator,
    this.autovalidateMode,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final borderRadius = BorderRadius.circular(AppRadius.lg);

    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      onChanged: onChanged,
      validator: validator,
      autovalidateMode: autovalidateMode,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: isDark
            ? Colors.white.withOpacity(0.9)
            : Colors.black.withOpacity(0.85),
      ),

      decoration: InputDecoration(
        hintText: hint,

        prefixIcon: Icon(
          icon,
          color: colorScheme.primary.withOpacity(0.7),
        ),

        hintStyle: TextStyle(
          color: isDark
              ? Colors.white.withOpacity(0.35)
              : Colors.black.withOpacity(0.35),
        ),

        contentPadding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 20,
        ),

        border: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(
            color: colorScheme.primary.withOpacity(0.15),
            width: 1,
          ),
        ),


        enabledBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(
            color: colorScheme.primary.withOpacity(0.15),
            width: 1,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(
            color: colorScheme.primary,
            width: 2,
          ),
        ),


        errorBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: const BorderSide(
            color: Colors.redAccent,
            width: 1,
          ),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: const BorderSide(
            color: Colors.red,
            width: 2,
          ),
        ),
      ),
    );
  }
}