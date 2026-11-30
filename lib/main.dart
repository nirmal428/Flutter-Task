
import 'package:flutter/material.dart';
import 'test.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int selectedIndex = 0;

  final List<Widget> pages = const [
    CounterPage(),
    Center(child: Text("Home Page", style: TextStyle(fontSize: 25))),
    Center(child: Text("Profile Page", style: TextStyle(fontSize: 25))),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(

        // AppBar
        appBar: AppBar(
          title: const Text("My Flutter App"),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),

        // Drawer
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [

              const DrawerHeader(
                decoration: BoxDecoration(color: Colors.blue),
                child: Text(
                  "My Application",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                  ),
                ),
              ),

              ListTile(
                leading: const Icon(Icons.home),
                title: const Text("Home"),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedIndex = 1;
                  });
                },
              ),

              ListTile(
                leading: const Icon(Icons.person),
                title: const Text("Profile"),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedIndex = 2;
                  });
                },
              ),

              ListTile(
                leading: const Icon(Icons.calculate),
                title: const Text("Counter"),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    selectedIndex = 0;
                  });
                },
              ),
            ],
          ),
        ),

        // Body
        body: pages[selectedIndex],

        // Bottom Navigation Bar
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          items: const [

            BottomNavigationBarItem(
              icon: Icon(Icons.calculate),
              label: "Counter",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile",
            ),

          ],
        ),

      ),
    );
  }
}
