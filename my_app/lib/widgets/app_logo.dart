import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.size = 76,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Image.asset(
        'lib/assets/image/logo.png',
        width: size,
        height: size,
        fit: BoxFit.contain,

        errorBuilder: (context, error, stackTrace) {
          debugPrint('LOGO ERROR: $error');

          return const Icon(
            Icons.error_outline,
            color: Colors.red,
          );
        },
      ),
    );
  }
}