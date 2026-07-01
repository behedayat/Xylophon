import 'package:flutter/material.dart';

class AuthBackground extends StatefulWidget {
  final Widget child;

  const AuthBackground({
    super.key,
    required this.child,
  });

  @override
  State<AuthBackground> createState() => _AuthBackgroundState();
}

class _AuthBackgroundState extends State<AuthBackground>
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
    final size = MediaQuery.of(context).size;

    final isDark = theme.brightness == Brightness.dark;

    return Stack(
      children: [

        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Stack(
              children: [

                Positioned(
                  top: size.height * 0.18 +
                      (_controller.value * 18),
                  left: size.width * 0.12,
                  child: _glow(
                    colorScheme.primary.withOpacity(
                      isDark ? 0.12 : 0.06,
                    ),
                    isDark: isDark,
                  ),
                ),

                Positioned(
                  bottom: size.height * 0.18 -
                      (_controller.value * 15),
                  right: size.width * 0.08,
                  child: _glow(
                    colorScheme.secondary.withOpacity(
                      isDark ? 0.10 : 0.05,
                    ),
                    size: 160,
                    isDark: isDark,
                  ),
                ),
              ],
            );
          },
        ),


        widget.child,
      ],
    );
  }

  Widget _glow(
      Color color, {
        double size = 120,
        required bool isDark,
      }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,

        color: isDark
            ? color.withOpacity(0.15)
            : color,

        boxShadow: [
          BoxShadow(
            color: color.withOpacity(isDark ? 0.25 : 0.35),
            blurRadius: isDark ? 30 : 40,
            spreadRadius: isDark ? 6 : 10,
          ),
        ],
      ),
    );
  }
}