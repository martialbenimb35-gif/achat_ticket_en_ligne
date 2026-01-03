import 'package:flutter/material.dart';

class SafariColors {
  // Couleurs extraites de la maquette Figma
  static const Color primaryDark = Color(0xFF44388C); // Violet foncé [cite: 40]
  static const Color accentPurple = Color(0xFF6552D9); // Mauve [cite: 41]
  static const Color primaryPink = Color(0xFFF25E7A); // Rose/Corail [cite: 42]

  // Dégradé de fond utilisé sur tous les écrans
  static const Gradient mainGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryPink, primaryDark],
  );
}