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

  // ДОБАВЛЕННЫЕ ЦВЕТА
  static const Color darkGray = Color(0xFF121212);      // Для градиента меню
  static const Color brownGray = Color(0xFF3F3430);     // Для градиента меню
  static const Color darkBrownGray = Color(0xFF312F2F); // Для градиента меню
  static const Color beige = Color(0xFFB9A28E);         // Синоним textPrimary

  // Градиенты из Фигмы
  static const LinearGradient menuGradient = LinearGradient(
    begin: Alignment(0.0, -1.0),
    end: Alignment(0.0, 1.0),
    colors: [
      Color(0xFF121212),  // darkGray
      Color(0xFF3F3430),  // brownGray
      Color(0xFF312F2F),  // darkBrownGray
    ],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFCDA683),  // goldLight
      Color(0xFF735233),  // goldDark
    ],
  );

  // ДОБАВЛЕННЫЙ ГРАДИЕНТ (для индикатора ресурсов)
  static LinearGradient resourceGradient(double opacity) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        whiteWithOpacity(0.95),
        whiteWithOpacity(0.8),
      ],
    );
  }

  // Тени
  static List<BoxShadow> get defaultShadow => [
    BoxShadow(
      color: Colors.black.withOpacity(0.25),
      blurRadius: 4.26,
      offset: const Offset(0, 4.26),
    ),
  ];

  // ТЕНИ
  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: blackWithOpacity(0.15),
      blurRadius: 8,
      spreadRadius: 1,
    ),
  ];

  static List<BoxShadow> get starButtonShadow => [
    BoxShadow(
      color: goldWithOpacity(0.7),
      blurRadius: 20,
      spreadRadius: 3,
    ),
    BoxShadow(
      color: whiteWithOpacity(0.3),
      blurRadius: 15,
      spreadRadius: -2,
    ),
  ];

  // Полупрозрачные варианты
  static Color goldWithOpacity(double opacity) => gold.withOpacity(opacity);
  static Color blackWithOpacity(double opacity) => Colors.black.withOpacity(opacity);
  static Color whiteWithOpacity(double opacity) => Colors.white.withOpacity(opacity);

  static Color darkGrayWithOpacity(double opacity) => darkGray.withOpacity(opacity);
  static Color brownGrayWithOpacity(double opacity) => brownGray.withOpacity(opacity);
  static Color textPrimaryWithOpacity(double opacity) => textPrimary.withOpacity(opacity);
}