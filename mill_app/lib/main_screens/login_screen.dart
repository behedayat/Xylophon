import 'dart:math' as math;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mill_app/core/services/auth_service.dart';
import 'package:mill_app/main_screens/home_screen.dart';
import 'package:mill_app/main_screens/sign_up_screen.dart';
import 'package:mill_app/main_screens/welcome_screen.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import '../core/constant/constant.dart';
import '../widgets/auth_logo.dart';
import '../widgets/bottom_text.dart';
import '../widgets/buttons.dart';
import '../widgets/navBar.dart';
import '../widgets/social_button.dart';
import '../widgets/text_field.dart';

class LoginScreen extends StatefulWidget {
  static const String id = "/login";
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _PremiumUltraLoginScreenState();
}

class _PremiumUltraLoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String erroreMessage = '';
  bool erroreOcurrate=false,showSpinner=false;
  late AnimationController _borderController;
  late AnimationController _floatingController;

  @override
  void initState() {
    super.initState();

    _borderController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )
      ..repeat();


    _floatingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _borderController.dispose();
    _floatingController.dispose();
    super.dispose();
  }

  @override
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final Size screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: ModalProgressHUD(
        inAsyncCall: showSpinner,
        child: Stack(
          children: [

            AnimatedBuilder(
              animation: _floatingController,
              builder: (context, child) {
                return Stack(
                  children: [
                    Positioned(
                      top: screenSize.height * 0.2 +
                          (_floatingController.value * 20),
                      left: screenSize.width * 0.1,
                      child: _blurCircle(
                        color: colorScheme.primary.withOpacity(0.06),
                      ),
                    ),
                    Positioned(
                      bottom: screenSize.height * 0.15 -
                          (_floatingController.value * 15),
                      right: screenSize.width * 0.05,
                      child: _blurCircle(
                        size: 160,
                        color: colorScheme.secondary.withOpacity(0.05),
                      ),
                    ),
                  ],
                );
              },
            ),
            Positioned(
              top: 40,
              left: 20,
              child: SafeArea(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, WelcomeScreen.id);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 18,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),

            Center(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.only(top: 60),
                  child: Stack(
                    alignment: Alignment.topCenter,
                    clipBehavior: Clip.none,
                    children: [

                      AnimatedBuilder(
                        animation: _borderController,
                        builder: (context, child) {
                          return CustomPaint(
                            painter: UltraNeonPainter(
                              progress: _borderController.value,
                              borderRadius: 28,
                            ),
                            child: child,
                          );
                        },
                        child: Container(
                          width: screenSize.width * 0.88,
                          padding: const EdgeInsets.fromLTRB(24, 80, 24, 24),
                          decoration: BoxDecoration(
                            color: theme.cardColor.withOpacity(isDark ? 0.9 : 0.92),
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [
                              BoxShadow(
                                color: colorScheme.primary.withOpacity(0.05),
                                blurRadius: 40,
                                offset: const Offset(0, 20),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'WELCOME BACK',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  letterSpacing: 2,
                                  fontWeight: FontWeight.bold,
                                  color: theme.textTheme.bodyMedium?.color,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Container(
                                width: 40,
                                height: 3,
                                decoration: BoxDecoration(
                                  color: colorScheme.primary,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),

                              const SizedBox(height: 32),

                              Form(
                                key: _formKey,
                                child: Column(
                                  children: [
                                    PremiumTextField(
                                      hint: "Username or Email",
                                      icon: Icons.alternate_email_rounded,
                                   controller: _emailController,
                                        autovalidateMode: AutovalidateMode.onUserInteraction,
                                      validator: (email) {
                                        if (email == null || email.trim().isEmpty) {
                                          return "Please enter your email";
                                        }

                                        final regex = RegExp(
                                          r'^[a-zA-Z0-9._%+-]+@gmail\.com$',
                                        );

                                        if (!regex.hasMatch(email.trim())) {
                                          return "Please enter a valid Gmail address";
                                        }

                                        return null;
                                      },
                                    ),
                                    const SizedBox(height: 16),

                                    PremiumTextField(
                                      hint: "Password",
                                      icon: Icons.lock_open_rounded,
                                      isPassword: true,
                                     controller: _passwordController,
                                      autovalidateMode: AutovalidateMode.onUserInteraction,
                                      validator: (password) {
                                        if (password == null || password.length < 8) {
                                          return "The password should be at least 8 characters.";
                                        }
                                        return null;
                                      },
                                    ),
                                  ],
                                ),
                              ),



                              const SizedBox(height: 12),

                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: () {},
                                  child: Text(
                                    'Forgot Password?',
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.textTheme.bodyMedium?.color?.withOpacity(0.6),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 24),
                              Visibility(
                                visible:erroreOcurrate ,
                                child: Text(
                                  erroreMessage,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              PremiumButton(
                                text: "Get Started →",
                                onTap: () async {
                                  if (_formKey.currentState!.validate()) {
                                    try {
                                      setState(() {
                                        showSpinner=true;
                                        erroreOcurrate=false;
                                      });

                                      await AuthService().signIn(
                                        _emailController.text.trim(),
                                        _passwordController.text.trim(),
                                      )
                                          .then((value) {
                                        Navigator.pop(context);
                                        Navigator.pushReplacementNamed(
                                          context,
                                          NavBar.id,
                                        );
                                      });
                                      setState(() {
                                        showSpinner=false;
                                      });
                                    } catch (e) {
                                      setState(() {
                                        showSpinner=false;
                                        erroreOcurrate=true;
                                        erroreMessage = e.toString().split(
                                          ']',
                                        )[1];
                                      });
                                    }
                                  }
                                },
                              ),

                              const SizedBox(height: 24),

                              BottomText(
                                leftText: "New Here? ",
                                actionText: "Create Account",
                                onTap: () {
                                  Navigator.pushNamed(context, SignupScreen.id);
                                },
                              ),
                              const SizedBox(height: 50),

                              SocialButtons(

                                    onGoogleTap: () async {
                                      print("Google is clicked");

                                      AuthService auth = AuthService();
                                      User? user = await auth.signInWithGoogle();

                                      if (user != null) {
                                        Navigator.pushReplacementNamed(context, HomeScreen.id);
                                      }
                                    },

                                    onFacebookTap: () async {
                                      print("Facebook is clicked");

                                      AuthService auth = AuthService();
                                      User? user = await auth.signInWithFacebook();

                                      if (user != null) {
                                        Navigator.pushReplacementNamed(context, HomeScreen.id);
                                      }
                                    },

                                onAppleTap: () async {

                                },
                              ),
                            ],
                          ),
                        ),
                      ),

                      AnimatedBuilder(
                        animation: _floatingController,
                        builder: (context, child) {
                          return Positioned(
                            top: -65 +
                                (math.sin(_floatingController.value * math.pi) * 6),
                            child: child!,
                          );
                        },
                        child: const AuthLogo(size: 130),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _blurCircle({double size = 120, required Color color}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 40,
            spreadRadius: 10,
          ),
        ],
      ),
    );
  }
}

class UltraNeonPainter extends CustomPainter {
  final double progress;
  final double borderRadius;

  UltraNeonPainter({required this.progress, required this.borderRadius});

  @override void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));
    final paint1 = Paint()
      ..shader = LinearGradient(colors: [
        Colors.transparent,
        AppColors.primary,
        AppColors.primary.withOpacity(0.2),
        Colors.transparent,
      ],
        stops: const [0.0, 0.5, 0.8, 1.0],
        transform: GradientRotation(progress * 2 * math.pi),).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    final paint2 = Paint()
      ..shader = LinearGradient(
        colors: [Colors.transparent, AppColors.secondary, Colors.transparent,],
        stops: const [0.1, 0.5, 0.9],
        transform: GradientRotation(-progress * 2 * math.pi),).createShader(
          rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    canvas.drawRRect(rrect, paint1);
    canvas.drawRRect(rrect, paint2);
  }

  @override
  bool shouldRepaint(covariant UltraNeonPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}