import 'package:edume/Sign_in.dart';
import 'package:edume/dotpages/thirdDot.dart';
import 'package:edume/sign_up.dart';
import 'package:flutter/material.dart';
import 'dotpages/secondDot.dart';
import 'home.dart';
import 'dotpages/firstDot.dart';
void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(


      debugShowCheckedModeBanner: false,

      initialRoute: '/',
      routes: {
        '/': (context)=>Home(),
        '/firstDot':(context)=> FirstDot(),
        '/secondDot':(context)=> SecondDot(),
        '/thirdDot':(context)=> ThirdDot(),
        '/loginScreen':(context)=> LoginScreen(),
        '/signUpScreeen':(context)=> SignUpScreen(),
        '/varifation':(context)=> SignUpScreen()


      },
    );
  }
}






