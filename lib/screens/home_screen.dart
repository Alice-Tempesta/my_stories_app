import 'package:flutter/material.dart';
import 'package:my_stories_app/screens/story_screen.dart';
import '../widgets/story/story_cover_with_frames.dart';
import '../models/story_model.dart';
import '../theme/app_theme.dart';

/**
 * ГЛАВНЫЙ ЭКРАН - показывает одну историю по центру
 */
class HomeScreen extends StatelessWidget {
  final StoryModel story;

  const HomeScreen({
    Key? key,
    required this.story,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: StoryCoverWithFrames(
        imagePath: story.coverImagePath,
        vectorPath: 'assets/cover_history/octagon.svg',
        size: 250,

        // НАСТРОЙКИ ДЛЯ ОКТАГОНА
        vectorScale: 1.05,                    // на 50% БОЛЬШЕ обложки

        // ПОЗИЦИОНИРОВАНИЕ
        vectorOffset: const Offset(-5, -5),   // dx:0, dy:-30 (сдвиг вверх)

        vectorRotation: 45.0,                 // поворот на 45 градусов
        vectorOpacity: 0.9,                    // прозрачность
        vectorColor: AppTheme.goldDark,            // золотой цвет

        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const StoryScreen(),
            ),
          );
        },
      ),
    );
  }
}
