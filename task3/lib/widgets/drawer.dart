
import 'package:flutter/material.dart';
import '../utils/colors.dart';

class CustomDrawer extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const CustomDrawer({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.background,

      child: Column(
        children: [
          // Profile Header
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              color: AppColors.cardBackground,
            ),

            currentAccountPicture: const CircleAvatar(
              backgroundColor: AppColors.primary,
              child: Icon(
                Icons.person,
                size: 40,
                color: AppColors.background,
              ),
            ),

            accountName: const Text(
              'Your Name',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),

            accountEmail: const Text(
              'Flutter Developer',
              style: TextStyle(
                color: AppColors.textSecondary,
              ),
            ),
          ),

          // Navigation Items
          drawerItem(
            context,
            icon: Icons.home_outlined,
            title: 'Home',
            index: 0,
          ),

          drawerItem(
            context,
            icon: Icons.person_outline,
            title: 'About',
            index: 1,
          ),

          drawerItem(
            context,
            icon: Icons.work_outline,
            title: 'Projects',
            index: 2,
          ),

          drawerItem(
            context,
            icon: Icons.code,
            title: 'Skills',
            index: 3,
          ),

          drawerItem(
            context,
            icon: Icons.contact_mail_outlined,
            title: 'Contact',
            index: 4,
          ),

          const Spacer(),

          const Divider(color: AppColors.textSecondary),

          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              '© 2026 My Portfolio',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required int index,
  }) {
    final bool isSelected = selectedIndex == index;

    return ListTile(
      leading: Icon(
        icon,
        color: isSelected
            ? AppColors.primary
            : AppColors.textSecondary,
      ),

      title: Text(
        title,
        style: TextStyle(
          color: isSelected
              ? AppColors.primary
              : AppColors.textPrimary,
          fontWeight:
              isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),

      selected: isSelected,
      selectedTileColor: AppColors.cardBackground,

      onTap: () {
        Navigator.pop(context);
        onItemSelected(index);
      },
    );
  }
}
