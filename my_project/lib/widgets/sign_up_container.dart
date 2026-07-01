import 'package:flutter/material.dart';
import 'package:MillApp/components/constant.dart';

class SignUpContainer extends StatelessWidget {
  const SignUpContainer({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 40,

      decoration: BoxDecoration(
        color: kWhiteColor.withOpacity(0.4),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(child: Text("Sign Up",style: TextStyle(color: Colors.white),)),




    );
  }
}