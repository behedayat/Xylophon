import 'package:flutter/material.dart';
import 'package:MillApp/main.dart';
import 'package:MillApp/main_screens/SignUp_screen.dart';
class textField extends StatelessWidget {
  final IconData? icon;
  final String label;

  const textField({
    super.key,
    this.icon,
    required this.label, Color? cursorColor,  TextStyle? style, InputDecoration? decoration,
  });

  @override
  Widget build(BuildContext context) {
    return textField(

      cursorColor: Colors.white,
      style: TextStyle(color: Colors.white ),
      decoration: InputDecoration(

        icon: Icon(icon,color: Colors.white,),
        hintText: label,
        hintStyle: TextStyle(color: Colors.white),

      ), label: label,
    );
  }
}