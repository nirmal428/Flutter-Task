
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

  int selectedIndex = 0;

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {

    final List<Widget> pages = [
      const HomePage(),
      const ProjectScreen(),
      const SkillScreen(),
      ContactScreen(
        onBack: () {
          onItemTapped(0);
        },
      ),
    ];

    final List<String> pageTitles = [
      'Home',
      'Projects',
      'Skills',
      'Contact',
    ];

    return Scaffold(
      appBar: CustomAppBar(
        title: pageTitles[selectedIndex],
      ),

      drawer: CustomDrawer(
        selectedIndex: selectedIndex,
        onItemSelected: onItemTapped,
      ),

      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),

      bottomNavigationBar: CustomNavBar(
        selectedIndex: selectedIndex,
        onItemSelected: onItemTapped,
      ),
    );
  }
}
