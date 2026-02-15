import 'package:flutter/material.dart';

class AppNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const AppNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      backgroundColor: Colors.white,
      selectedItemColor: const Color(0xFF212121),
      unselectedItemColor: const Color(0xFFBDBDBD),
      type: BottomNavigationBarType.fixed,

      onTap: onTap,

      items: const [
        BottomNavigationBarItem(
          icon: ImageIcon(AssetImage('assets/images/logotype.png')),
          label: 'logo',
        ),
        BottomNavigationBarItem(
          icon: ImageIcon(AssetImage('assets/images/bag.png')),
          label: 'bag',
        ),
        BottomNavigationBarItem(
          icon: ImageIcon(AssetImage('assets/images/heart.png')),
          label: 'favorite',
        ),
        BottomNavigationBarItem(
          icon: ImageIcon(AssetImage('assets/images/user.png')),
          label: 'profile',
        ),
      ],
    );
  }
}
