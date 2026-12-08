
import 'package:flutter/material.dart';
import '../utils/colors.dart';

class CustomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const CustomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: onItemSelected,

      type: BottomNavigationBarType.fixed,

      backgroundColor: AppColors.cardBackground,

      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.textSecondary,

      selectedFontSize: 12,
      unselectedFontSize: 11,

      showSelectedLabels: true,
      showUnselectedLabels: true,

      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'About',
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.work_outline),
          activeIcon: Icon(Icons.work),
          label: 'Projects',
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.code),
          activeIcon: Icon(Icons.code),
          label: 'Skills',
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.contact_mail_outlined),
          activeIcon: Icon(Icons.contact_mail),
          label: 'Contact',
        ),
      ],
    );
  }
}
