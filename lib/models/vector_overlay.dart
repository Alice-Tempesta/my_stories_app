import 'package:flutter/material.dart';

/**
 * Модель для векторного изображения поверх обложки
 * Позволяет задать: путь к SVG, размер, поворот, позицию
 */
class VectorOverlay {
  final String path;           // Путь к SVG файлу
  final double size;           // Размер (от 0 до 1, где 1 = 100% от обложки)
  final Alignment alignment;   // Позиция на обложке
  final double rotation;       // Угол поворота в градусах
  final bool isVisible;        // Видимость

  const VectorOverlay({
    required this.path,
    this.size = 0.5,
    this.alignment = Alignment.center,
    this.rotation = 0.0,
    this.isVisible = true,
  });

  // Вспомогательный метод для создания копии с изменениями
  VectorOverlay copyWith({
    String? path,
    double? size,
    Alignment? alignment,
    double? rotation,
    bool? isVisible,
  }) {
    return VectorOverlay(
      path: path ?? this.path,
      size: size ?? this.size,
      alignment: alignment ?? this.alignment,
      rotation: rotation ?? this.rotation,
      isVisible: isVisible ?? this.isVisible,
    );
  }

  // Преобразует градусы в радианы для Transform.rotate
  double get radians => rotation * 3.14159 / 180;
}