import 'package:flutter/material.dart';

class SplashLogoBadge extends StatelessWidget {
  final double size;

  const SplashLogoBadge({super.key, this.size = 119});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(size / 2),
      ),
      child: Center(
        child: Image.asset(
          'assets/images/logo.png',
          width: size * 0.65,
          height: size * 0.65,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Text(
              'J',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: size * 0.52,
                fontWeight: FontWeight.w800,
                fontStyle: FontStyle.italic,
                color: const Color(0xFF40189D),
                height: 1.0,
              ),
            );
          },
        ),
      ),
    );
  }
}
