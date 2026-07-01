import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:math' as math ;

class AuthLogo extends StatefulWidget {
  final double size;

  const AuthLogo({
    super.key,
    this.size = 290,
  });

  @override
  State<AuthLogo> createState() => _AuthLogoState();
}

class _AuthLogoState extends State<AuthLogo>
    with TickerProviderStateMixin {

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(
            0,
            math.sin(_controller.value * math.pi) * 6,
          ),
          child: child,
        );
      },
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: colorScheme.surface,
          shape: BoxShape.circle,

          boxShadow: [
            BoxShadow(
              color: colorScheme.primary.withOpacity(0.25),
              blurRadius: 25,
              offset: const Offset(0, 12),
            ),
            BoxShadow(
              color: colorScheme.secondary.withOpacity(0.15),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),

        padding: const EdgeInsets.all(3),

        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,

            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                colorScheme.surface,
                colorScheme.primary.withOpacity(0.08),
              ],
            ),
          ),

          child: Center(
            child: SvgPicture.asset(
              "assets/images/mill.svg",
              fit: BoxFit.contain,
              width: widget.size * 0.57,
            ),
          ),
        ),
      ),
    );
  }
}