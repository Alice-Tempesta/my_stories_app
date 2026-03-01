import 'package:flutter/material.dart';

class AppTheme {
  // Основные цвета из Фигмы
  static const Color background = Color(0xFFFFFFFF);
  static const Color gold = Color(0xFFC59D77);
  static const Color goldLight = Color(0xFFCDA683);
  static const Color goldDark = Color(0xFF735233);
  static const Color textPrimary = Color(0xFFB9A28E);
  static const Color textDark = Color(0xFF191919);
  static const Color darkBg = Color(0xFF120D08);

  // Градиенты из Фигмы
  static const LinearGradient menuGradient = LinearGradient(
    begin: Alignment(0.0, -1.0),
    end: Alignment(0.0, 1.0),
    colors: [
      Color(0xFF121212),
      Color(0xFF3F3430),
      Color(0xFF312F2F),
    ],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFCDA683),
      Color(0xFF735233),
    ],
  );

  // Тени
  static List<BoxShadow> get defaultShadow => [
    BoxShadow(
      color: Colors.black.withOpacity(0.25),
      blurRadius: 4.26,
      offset: const Offset(0, 4.26),
    ),
  ];
}