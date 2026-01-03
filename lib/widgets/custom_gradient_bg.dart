import 'package:flutter/material.dart';
import '../core/constants.dart';

class CustomGradientBg extends StatelessWidget {
  final Widget child;
  const CustomGradientBg({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: SafariColors.mainGradient,
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: child,
      ),
    );
  }
}