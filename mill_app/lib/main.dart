import 'package:flutter/material.dart';
import 'package:mill_app/main_screens/home_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'core/theme/app_theme.dart';

import 'firebase_options.dart';
import 'widgets/navBar.dart';
import 'main_screens/welcome_screen.dart';
import 'main_screens/login_screen.dart';
import 'main_screens/sign_up_screen.dart';
import 'sub_screen/chat_screen.dart';
import 'sub_screen/setting.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MillApp());
}

class MillApp extends StatelessWidget {
  const MillApp({super.key});

  @override
  Widget build(BuildContext context) {
   return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MillApp',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,

      initialRoute: WelcomeScreen.id,

      routes: {
        WelcomeScreen.id: (context) => const WelcomeScreen(),
        LoginScreen.id: (context) => const LoginScreen(),
        SignupScreen.id: (context) => const SignupScreen(),
        ChatScreen.id: (context) => const ChatScreen(),
        Settings.id: (context) => const Settings(),
        HomeScreen.id: (context) => const HomeScreen(),
        NavBar.id: (context) => const NavBar(),
      },
    );
  }
}