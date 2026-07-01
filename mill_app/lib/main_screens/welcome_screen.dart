import 'package:flutter/material.dart';
import 'package:mill_app/main_screens/login_screen.dart';
import 'package:mill_app/main_screens/sign_up_screen.dart';

import '../widgets/auth_background.dart';
import '../widgets/auth_logo.dart';

class WelcomeScreen extends StatefulWidget {
  static const String id = "/welcome";
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> fade;
  late Animation<Offset> slideLogo;
  late Animation<Offset> slideText;
  late Animation<Offset> slideButtons;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    slideLogo = Tween<Offset>(
      begin: const Offset(0, -0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    slideText = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.7, curve: Curves.easeOutCubic),
      ),
    );

    slideButtons = Tween<Offset>(
      begin: const Offset(0, 0.6),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _controller.forward();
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
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: colorScheme.surface,

      body: Center(
        child: AuthBackground(
          child: FadeTransition(
            opacity: fade,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  SlideTransition(
                    position: slideLogo,
                    child: const AuthLogo(size: 260),
                  ),

                  const SizedBox(height: 45),


                  SlideTransition(
                    position: slideText,
                    child: Column(
                      children: [
                        Text(
                          "WELCOME",
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Experience luxury beauty booking",
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: isDark
                                ? Colors.white.withOpacity(0.6)
                                : Colors.black.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),


                  SlideTransition(
                    position: slideButtons,
                    child: Column(
                      children: [

                        _animatedButton(
                          context,
                          text: "LOGIN",
                          color: colorScheme.primary,
                          onTap: () {
                            Navigator.pushNamed(context, LoginScreen.id);
                          },
                        ),

                        const SizedBox(height: 15),

                        _animatedButton(
                          context,
                          text: "CREATE ACCOUNT",
                          color: colorScheme.secondary,
                          onTap: () {
                            Navigator.pushNamed(context, SignupScreen.id);
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 100),


                  FadeTransition(
                    opacity: fade,
                    child: Text(
                      "Secure • Fast • Premium Experience",
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDark
                            ? Colors.white.withOpacity(0.35)
                            : Colors.black.withOpacity(0.35),
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _animatedButton(
      BuildContext context, {
        required String text,
        required Color color,
        required VoidCallback onTap,
      }) {
    final theme = Theme.of(context);

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 250),
      tween: Tween(begin: 1, end: 1),
      builder: (context, value, child) {
        return GestureDetector(
          onTapDown: (_) {},
          onTapUp: (_) {},
          onTap: onTap,
          child: AnimatedScale(
            scale: 1,
            duration: const Duration(milliseconds: 200),
            child: SizedBox(
              width: 260,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                onPressed: onTap,
                child: Text(
                  text,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}