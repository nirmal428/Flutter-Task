import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.size = 76,
  });

  // Logo size
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,

      decoration: BoxDecoration(
        color: const Color(0xFF6750A4),

        borderRadius: BorderRadius.circular(
          size * 0.30,
        ),
      ),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(
          size * 0.30,
        ),

        child: Image.asset(
          'assets/images/app_logo.png',
          width: size,
          height: size,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}