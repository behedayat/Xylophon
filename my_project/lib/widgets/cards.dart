import 'package:flutter/material.dart';
import 'package:MillApp/main.dart';
import 'package:MillApp/constant.dart';
class Cards extends StatelessWidget {
  final IconData? icon;
  final String? text;
  final Color? color;
  const Cards({this.icon,this.text,this.color});


  @override
  Widget build(BuildContext context) {
    return Container(
      width: kWidthContainer,
      height: kHeightContainer,

      decoration: BoxDecoration(

        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(

        children: [
          SizedBox(width: 30,),
          Icon(icon,color: Colors.white,),
          SizedBox(width: 70,),
          Center(child: Text(text!,style: TextStyle(color: Colors.white),)),
        ],
      ),
    );
  }
}