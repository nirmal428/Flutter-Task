
import 'package:flutter/material.dart';
import 'login_screen.dart';
import '../widgets/app_logo.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F6FB),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // App Logo
            const AppLogo(size: 100),

            const SizedBox(height: 20),

            // App Name
            const Text(
              'SocialHi',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6750A4),
              ),
            ),

            const SizedBox(height: 10),

            // Tagline
            const Text(
              'Connect with your people',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 35),

            // Loading Indicator
            const CircularProgressIndicator(
              color: Color(0xFF6750A4),
              strokeWidth: 3,
            ),
          ],
        ),
      ),
    );
  }
}
