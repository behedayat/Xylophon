import 'package:flutter/material.dart';
import '../main_screens/home_screen.dart';
import '../main_screens/profile_screen.dart';
import '../sub_screen/add_post.dart';

import '../widgets/nav_item.dart';

import 'floating_menu.dart';
import 'nav_custom.dart';

class NavBar extends StatefulWidget {
  static const String id = "/mainScreen";

  const NavBar({super.key});

  @override
  State<NavBar> createState() => _MainScreenState();
}

class _MainScreenState extends State<NavBar>
    with SingleTickerProviderStateMixin {

  int currentIndex = 0;
  bool isMenuOpen = false;

  late AnimationController _animationController;
  late Animation<double> _animation;

  final pages = const [
    HomeScreen(),
    SizedBox(),
    Profile(),
  ];

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _animation = Tween<double>(
      begin: 0,
      end: 0,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onTap(int index) {
    if (index == 1) {
      setState(() {
        currentIndex = 1;
        isMenuOpen = !isMenuOpen;
      });
      return;
    }

    setState(() {
      currentIndex = index;
      isMenuOpen = false;
    });
  }

  void _openCategory(String category) {
    setState(() {
      isMenuOpen = false;
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddPost(category: category),
      ),
    );
  }

  Widget _floatingButton({
    required IconData icon,
    required double dx,
    required double dy,
    required String category,
  }) {
    return Transform.translate(
      offset: Offset(dx, -dy),
      child: FloatingMenuItem(
        icon: icon,
        onTap: () => _openCategory(category),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          IndexedStack(
            index: currentIndex == 1 ? 0 : currentIndex,
            children: pages,
          ),

          if (isMenuOpen)
            Positioned(
              bottom: 91,
              left: 0,
              right: 0,
              child: SizedBox(
                height: 180,
                child: Stack(
                  alignment: Alignment.center,
                  children: [

                    _floatingButton(
                      icon: Icons.directions_car,
                      dx: -80,
                      dy: -50,
                      category: "car",
                    ),

                    _floatingButton(
                      icon: Icons.flash_on,
                      dx: 0,
                      dy: 10,
                      category: "electronics",
                    ),

                    _floatingButton(
                      icon: Icons.home,
                      dx: 80,
                      dy: -50,
                      category: "property",
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(
          bottom: 20,
          left: 100,
          right: 100,
        ),
        child: SizedBox(
          height: 55,
          child: AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return CustomPaint(
                painter: NavCustomPainter(
                  itemCount: 3,
                  selectedIndex:
                  currentIndex == 1
                      ? 1
                      : currentIndex.toDouble(),
                ),
                child: child,
              );
            },
            child: Row(
              children: [

                NavItem(
                  icon: Icons.home_outlined,
                  selected: currentIndex == 0,
                  onTap: () => _onTap(0),
                ),

                NavItem(
                  icon: Icons.add,
                  selected: isMenuOpen,
                  isAddButton: true,
                  isMenuOpen: isMenuOpen,
                  onTap: () => _onTap(1),
                ),

                NavItem(
                  icon: Icons.person_outline,
                  selected: currentIndex == 2,
                  onTap: () => _onTap(2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}