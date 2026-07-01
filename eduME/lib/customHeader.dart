import 'package:flutter/material.dart';

class CustomHeader extends StatelessWidget {
  final String title;

  const CustomHeader({super.key, required this.title, required bool showBack});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      child: Stack(
        children: [

          Container(
            color: Color(0xFFF4B400),
          ),


          Positioned(
            right: -70,
            top: -40,
            child: Container(
              width: 340,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
              color: Colors.yellow.shade200.withOpacity(0.5),
              ),
            ),
          ),


          Positioned(
            left: 20,
            bottom: 30,
            child: Text(
              title,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}