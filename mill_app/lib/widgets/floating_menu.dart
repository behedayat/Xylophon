import 'package:flutter/material.dart';

class FloatingMenuItem extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const FloatingMenuItem({
    super.key,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 51,
        height: 51,
        decoration: const BoxDecoration(
          color: Colors.black,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: Colors.white,
        ),
      ),
    );
  }
}