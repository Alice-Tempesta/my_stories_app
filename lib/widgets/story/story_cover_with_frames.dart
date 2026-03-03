import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../theme/app_theme.dart';
import '../shapes/octagon_clipper.dart';


/**
 * ОБЛОЖКА С ЗОЛОТЫМИ РАМКАМИ И МАСШТАБИРУЕМЫМ SVG
 *
 * Содержит:
 * - Золотую рамку-восьмиугольник (подложка)
 * - Картинку обложки
 * - SVG вектор ПОВЕРХ всего (может быть большим и выступать)
 *
 * Особенности:
 * - SVG может быть любого размера и выходить за границы
 * - Можно регулировать размер, позицию и поворот SVG
 */
class StoryCoverWithFrames extends StatelessWidget {
  final String imagePath;      // путь к картинке обложки
  final String vectorPath;     // путь к SVG файлу
  final double size;           // размер всего виджета
  final double cornerRatio;    // коэффициент среза углов
  final double frameWidth;     // толщина рамки
  final VoidCallback? onTap;
  final Alignment imageAlignment; // позиция картинки

  /// ПАРАМЕТРЫ ДЛЯ SVG (октагона)
  final double vectorScale;        // масштаб (1.0 = обычный размер)
  final Offset vectorOffset;       // смещение (dx, dy)
  final double vectorRotation;     // поворот в градусах
  final double vectorOpacity;      // прозрачность (0.0 - 1.0)
  final Color vectorColor;         // цвет вектора

  const StoryCoverWithFrames({
    Key? key,
    required this.imagePath,
    required this.vectorPath,
    this.size = 200,
    this.cornerRatio = 0.3,
    this.frameWidth = 4.0,
    this.onTap,
    this.imageAlignment = Alignment.center,

    // ПАРАМЕТРЫ SVG ПО УМОЛЧАНИЮ
    this.vectorScale = 1.2,           // на 20% больше
    this.vectorOffset = Offset.zero,  // без смещения
    this.vectorRotation = 0.0,        // без поворота
    this.vectorOpacity = 1.0,         // полностью непрозрачный
    this.vectorColor = Colors.white,  // белый цвет
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,  // РАЗРЕШАЕМ ВЫХОДИТЬ ЗА ГРАНИЦЫ!
          children: [
            // СЛОЙ 1: Золотая рамка (подложка)
            _buildFrameLayer(),

            // СЛОЙ 2: Обложка с картинкой
            _buildCoverWithPadding(),

            // СЛОЙ 3: SVG ПОВЕРХ ВСЕГО (может быть БОЛЬШИМ)
            _buildVectorLayer(),
          ],
        ),
      ),
    );
  }

  /// Золотая рамка
  Widget _buildFrameLayer() {
    return ClipPath(
      clipper: OctagonClipper(cornerRatio: cornerRatio),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: AppTheme.goldGradient,
         // border: Border.all(color: Colors.red, width: 2), // для отладки
        ),
      ),
    );
  }

  /// Обложка с картинкой
  Widget _buildCoverWithPadding() {
    return Padding(
      padding: EdgeInsets.all(frameWidth),
      child: SizedBox(
        width: size - (frameWidth * 2),
        height: size - (frameWidth * 2),
        child: ClipPath(
          clipper: OctagonClipper(cornerRatio: cornerRatio),
          child: _buildImage(),
        ),
      ),
    );
  }

  /// SVG СЛОЙ - может быть любого размера!
  Widget _buildVectorLayer() {
    // Базовый SVG
    Widget svg = SvgPicture.asset(
      vectorPath,
      width: size * vectorScale,      // масштабируем относительно size
      height: size * vectorScale,
      fit: BoxFit.contain,
      color: vectorColor.withOpacity(vectorOpacity),
    );

    // Применяем поворот, если нужно
    if (vectorRotation != 0) {
      svg = Transform.rotate(
        angle: vectorRotation * 3.14159 / 180,  // градусы в радианы
        child: svg,
      );
    }

    // Оборачиваем в Positioned для смещения
    return Positioned(
      left: vectorOffset.dx,
      top: vectorOffset.dy,
      right: null,
      bottom: null,
      child: svg,
    );
  }

  /// Картинка обложки
  Widget _buildImage() {
    return Image.asset(
      imagePath,
      fit: BoxFit.cover,
      alignment: imageAlignment,
      width: size - (frameWidth * 2),
      height: size - (frameWidth * 2),
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey[300],
          child: const Center(
            child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
          ),
        );
      },
    );
  }
}