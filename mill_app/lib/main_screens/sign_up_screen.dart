import 'dart:math' as math;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mill_app/core/services/auth_service.dart';
import 'package:mill_app/main_screens/welcome_screen.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import '../core/constant/constant.dart';
import '../widgets/auth_logo.dart';
import '../widgets/bottom_text.dart';
import '../widgets/buttons.dart';
import '../widgets/navBar.dart';
import '../widgets/social_button.dart';
import '../widgets/text_field.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  static const String id = "/signup";

  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen>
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
    )..repeat();

    _floatingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _borderController.dispose();
    _floatingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.white,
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
                      top:
                          screenSize.height * 0.2 +
                          (_floatingController.value * 20),
                      left: screenSize.width * 0.1,
                      child: _glowCircle(
                        AppColors.primary.withOpacity(0.06),
                        AppColors.secondary,
                      ),
                    ),
                    Positioned(
                      bottom:
                          screenSize.height * 0.15 -
                          (_floatingController.value * 15),
                      right: screenSize.width * 0.05,
                      child: _glowCircle(
                        AppColors.secondary.withOpacity(0.05),
                        AppColors.primary,
                        size: 160,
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
                              borderRadius: AppRadius.xxl * 1.2,
                            ),
                            child: child,
                          );
                        },
                        child: Container(
                          width: screenSize.width * 0.88,
                          padding: const EdgeInsets.fromLTRB(
                            AppSizes.lg * 1.2,
                            AppSizes.xl * 2.5,
                            AppSizes.lg * 1.2,
                            AppSizes.lg * 1.2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.white.withOpacity(0.92),
                            borderRadius: BorderRadius.circular(
                              AppRadius.xxl * 1.2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.04),
                                blurRadius: 40,
                                offset: const Offset(0, 20),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'CREATE ACCOUNT',
                                style: AppTextStyles.heading.copyWith(
                                  letterSpacing: 2,
                                  fontSize: 22,
                                  color: AppColors.black.withOpacity(0.85),
                                ),
                              ),

                              const SizedBox(height: AppSizes.xs),

                              Container(
                                width: 40,
                                height: 3,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),

                              const SizedBox(height: AppSizes.xl * 1.5),

                              Form(
                                key: _formKey,
                                child: Column(
                                  children: [
                                    const PremiumTextField(
                                      hint: 'Username',
                                      icon: Icons.person_outline_rounded,
                                    ),
                                    const SizedBox(height: AppSizes.lg),
                                    PremiumTextField(
                                      hint: "Username or Email",
                                      icon: Icons.alternate_email_rounded,
                                      controller: _emailController,

                                      autovalidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      validator: (email) {
                                        if (email == null ||
                                            email.trim().isEmpty) {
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
                                      autovalidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      validator: (password) {
                                        if (password == null ||
                                            password.length < 8) {
                                          return "The password should be at least 8 characters.";
                                        }
                                        return null;
                                      },
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: AppSizes.xl),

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
                                text: "Sign Up",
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

                              const SizedBox(height: AppSizes.xl),

                              BottomText(
                                leftText: "Already Have an Account ",
                                actionText: "Login",
                                onTap: () {
                                  Navigator.pushNamed(context, LoginScreen.id);
                                },
                              ),
                              const SizedBox(height: 50),

                              SocialButtons(
                                onGoogleTap: () async {
                                  AuthService auth = AuthService();

                                  User? user = await auth.signInWithGoogle();

                                  if (user != null) {
                                    print("Login Success: ${user.displayName}");

                                    Navigator.pushReplacementNamed(
                                      context,
                                      HomeScreen.id,
                                    );
                                  }
                                },

                                onFacebookTap: () async {
                                  AuthService auth = AuthService();

                                  User? user = await auth.signInWithFacebook();

                                  if (user != null) {
                                    print("Facebook Login Success: ${user.displayName}");

                                    Navigator.pushReplacementNamed(
                                      context,
                                      HomeScreen.id,
                                    );
                                  }
                                },
                                onAppleTap: () async {
                                  // Apple Sign In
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
                            top:
                                -65 +
                                (math.sin(_floatingController.value * math.pi) *
                                    6),
                            child: child!,
                          );
                        },
                        child: AuthLogo(size: 130),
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

  Widget _glowCircle(Color color, Color shadowColor, {double size = 120}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [
          BoxShadow(
            color: shadowColor.withOpacity(0.15),
            blurRadius: 40,
            spreadRadius: 10,
          ),
        ],
      ),
    );
  }
}
