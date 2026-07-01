import 'package:flutter/material.dart';
import '../core/constant/constant.dart';

class NavItem extends StatelessWidget {
  final IconData icon;
  final bool selected;
  final bool isAddButton;
  final bool isMenuOpen;
  final VoidCallback onTap;

  const NavItem({
    super.key,
    required this.icon,
    required this.selected,
    required this.onTap,
    this.isAddButton = false,
    this.isMenuOpen = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeOutBack,
              top: selected ? -35 : 0,
              child: AnimatedScale(
                duration: const Duration(milliseconds: 300),
                scale: selected ? 1 : 0,
                child: Container(
                  width: 54,
                  height: 54,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        color: AppColors.secondary,
                        shape: BoxShape.circle,
                      ),
                      child: isAddButton
                          ? AnimatedRotation(
                        turns: isMenuOpen ? 0.125 : 0,
                        duration:
                        const Duration(milliseconds: 300),
                        child: const Icon(
                          Icons.add,
                          color: Colors.white,
                        ),
                      )
                          : Icon(
                        icon,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: selected ? 0 : 1,
              child: Icon(
                icon,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}