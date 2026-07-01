import 'package:flutter/material.dart';

class NavCustomPainter extends CustomPainter {
  final int itemCount;
  final double selectedIndex;

  NavCustomPainter({
    required this.itemCount,
    required this.selectedIndex,
  });

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    double itemWidth = size.width / itemCount;
    double centerX = (itemWidth * selectedIndex) + (itemWidth / 2);

    Path path = Path();

    path.moveTo(0, 25);
    path.quadraticBezierTo(0, 0, 25, 0);

    path.lineTo(centerX - 45, 0);

    path.cubicTo(
      centerX - 30,
      0,
      centerX - 35,
      38,
      centerX,
      38,
    );

    path.cubicTo(
      centerX + 35,
      38,
      centerX + 30,
      0,
      centerX + 45,
      0,
    );

    path.lineTo(size.width - 25, 0);

    path.quadraticBezierTo(
      size.width,
      0,
      size.width,
      25,
    );

    path.lineTo(size.width, size.height - 25);

    path.quadraticBezierTo(
      size.width,
      size.height,
      size.width - 26,
      size.height,
    );

    path.lineTo(25, size.height);

    path.quadraticBezierTo(
      0,
      size.height,
      0,
      size.height - 25,
    );

    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}