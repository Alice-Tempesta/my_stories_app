import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../shapes/octagon_clipper.dart';

/**
 * Базовая обложка истории (без дополнительных рамок)
 * Просто восьмиугольная картинка
 */
class StoryCover extends StatelessWidget {
  /// Путь к изображению
  final String imagePath;

  /// Размер обложки (ширина и высота равны)
  final double size;

  /// Коэффициент среза углов
  final double cornerRatio;

  /// Действие при нажатии
  final VoidCallback? onTap;

  const StoryCover({
    Key? key,
    required this.imagePath,
    this.size = 200,
    this.cornerRatio = 0.3,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: size,
        height: size,
        child: ClipPath(
          clipper: OctagonClipper(cornerRatio: cornerRatio),
          child: _buildImage(),
        ),
      ),
    );
  }

  Widget _buildImage() {
    return Image.asset(
      imagePath,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey[300],
          child: Center(
            child: Icon(
              Icons.broken_image,
              size: size * 0.3,
              color: Colors.grey[600],
            ),
          ),
        );
      },
    );
  }
}