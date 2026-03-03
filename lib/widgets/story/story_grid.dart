import 'package:flutter/material.dart';
import 'story_cover_with_frames.dart';
import '../../models/story_model.dart';

/**
 * СЕТКА ИСТОРИЙ (для шахматного порядка)
 *
 * Отображает истории в виде сетки 2 колонки
 * с чередованием высоты (шахматный порядок)
 */
class StoryGrid extends StatelessWidget {
  // Список историй для отображения
  final List<StoryModel> stories;

  // Функция, вызываемая при нажатии на историю
  final Function(StoryModel) onStoryTap;

  // Путь к векторной иконке для всех историй
  final String vectorPath;

  const StoryGrid({
    Key? key,
    required this.stories,
    required this.onStoryTap,
    required this.vectorPath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      // Внутренние отступы сетки
      padding: const EdgeInsets.all(20),

      // Настройки сетки
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,        // 2 колонки
        crossAxisSpacing: 20,     // Отступ между колонками
        mainAxisSpacing: 30,      // Отступ между рядами
        childAspectRatio: 1,      // Квадратные ячейки
      ),

      // Количество элементов
      itemCount: stories.length,

      // Построитель каждого элемента
      itemBuilder: (context, index) {
        final story = stories[index];

        // ШАХМАТНЫЙ ПОРЯДОК:
        // четные индексы (0,2,4...) - без смещения
        // нечетные индексы (1,3,5...) - смещены вниз на 30px
        final double verticalOffset = index.isEven ? 0 : 30;

        return Transform.translate(
          // Применяем вертикальное смещение
          offset: Offset(0, verticalOffset),

          // Обложка истории
          child: StoryCoverWithFrames(
            imagePath: story.coverImagePath,
            vectorPath: vectorPath,
            size: 150,
            onTap: () => onStoryTap(story),
          ),
        );
      },
    );
  }
}