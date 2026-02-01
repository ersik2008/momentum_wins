// lib/widgets/bottom_nav_bar.dart
import 'package:flutter/material.dart';

class NavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const NavBar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      color: Colors.white,
      elevation: 10,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: Icon(
              Icons.local_fire_department,
              color: currentIndex == 0 ? Colors.deepOrange : Colors.grey,
            ),
            onPressed: () => onTap(0),
          ),
          const SizedBox(width: 40), // место под FAB
          IconButton(
            icon: Icon(
              Icons.bar_chart,
              color: currentIndex == 2 ? Colors.deepOrange : Colors.grey,
            ),
            onPressed: () => onTap(2),
          ),
        ],
      ),
    );
  }
}
