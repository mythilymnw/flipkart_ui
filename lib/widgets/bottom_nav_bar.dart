import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class FKBottomNavigationBar extends StatelessWidget {
  final int activeTabStateIndex;
  final ValueChanged<int> onTabChange;

  const FKBottomNavigationBar({
    super.key,
    required this.activeTabStateIndex,
    required this.onTabChange,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: activeTabStateIndex,
      onTap: onTabChange,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.flipkartBlue,
      unselectedItemColor: AppColors.textGreySecondary,
      selectedLabelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
      unselectedLabelStyle: const TextStyle(fontSize: 11),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.play_circle_outline), label: 'Play'),
        BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Categories'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Account'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: 'Cart'),
      ],
    );
  }
}
