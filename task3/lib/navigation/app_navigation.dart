
import 'package:flutter/material.dart';
import '../widgets/app_bar.dart';
import '../widgets/drawer.dart';
import '../widgets/nav_bar.dart';
import '../screens/home_screen.dart';
import '../screens/project_screen.dart';
import '../screens/contact_screen.dart';
import '../screens/skill_screen.dart';

class AppNavigation extends StatefulWidget {
  const AppNavigation({super.key});

  @override
  State<AppNavigation> createState() => _AppNavigationState();
}

class _AppNavigationState extends State<AppNavigation> {

  // Current selected page
  int selectedIndex = 0;

  // All application pages
  final List<Widget> pages = [
    const HomePage(),
    const ProjectScreen(),
    const SkillScreen(),
    const ContactScreen(),
  ];

  // Page titles
  final List<String> pageTitles = [
    'Home',
    'Projects',
    'Skills',
    'Contact',
  ];

  // Change selected page
  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // AppBar
      appBar: CustomAppBar(
        title: pageTitles[selectedIndex],
      ),

      // Drawer
      drawer: CustomDrawer(
        selectedIndex: selectedIndex,
        onItemSelected: onItemTapped,
      ),

      // Display selected page
      body: pages[selectedIndex],

      // Bottom Navigation Bar
      bottomNavigationBar: CustomNavBar(
        selectedIndex: selectedIndex,
        onItemSelected: onItemTapped,
      ),
    );
  }
}
