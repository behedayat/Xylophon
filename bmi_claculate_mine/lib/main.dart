import 'package:flutter/material.dart';
import 'package:bmi_claculate_mine/Constant.dart';
import 'package:bmi_claculate_mine/input_page.dart';
void  main()=> runApp(BMICalculator());
class BMICalculator extends StatelessWidget {
  const BMICalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme:ThemeData(
        scaffoldBackgroundColor:kForeAppBarColor ,
        appBarTheme: AppBarTheme(
          backgroundColor: kBackAppBarColor,
          foregroundColor: kForeAppBarColor,
        )
      ),
      home:InputPage(),
    );
  }
}

