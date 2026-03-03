import 'package:flutter/material.dart';

/**
 * Класс для создания восьмиугольной формы
 * Используется для обрезки любых виджетов в форме восьмиугольника
 *
 * Пример использования:
 * ClipPath(
 *   clipper: OctagonClipper(cornerRatio: 0.3),
 *   child: Container(color: Colors.red),
 * )
 */
class OctagonClipper extends CustomClipper<Path> {
  /// Коэффициент среза углов (0.0 - квадрат, 0.5 - почти круг)
  final double cornerRatio;

  const OctagonClipper({
    this.cornerRatio = 0.3,
  }) : assert(cornerRatio >= 0 && cornerRatio <= 0.5,
  'cornerRatio должен быть от 0 до 0.5');

  @override
  Path getClip(Size size) {
    final path = Path();

    // Вычисляем смещение для среза углов
    final double offset = size.width * cornerRatio;

    // Двигаемся по часовой стрелке, начиная с верхней точки
    path.moveTo(offset, 0);                                   // Верхний левый скос
    path.lineTo(size.width - offset, 0);                      // Верхняя грань
    path.lineTo(size.width, offset);                          // Правый верхний скос
    path.lineTo(size.width, size.height - offset);            // Правая грань
    path.lineTo(size.width - offset, size.height);            // Правый нижний скос
    path.lineTo(offset, size.height);                         // Нижняя грань
    path.lineTo(0, size.height - offset);                     // Левый нижний скос
    path.lineTo(0, offset);                                   // Левая грань
    path.close();                                              // Замыкаем (возврат в начало)

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}