/**
 * Модель данных для одной истории
 * Содержит всю информацию, нужную для отображения
 */
class StoryModel {
  /// Уникальный идентификатор истории
  final String id;

  /// Путь к изображению обложки (может быть jpg, png или gif)
  final String coverImagePath;

  /// Название истории
  final String title;

  /// Описание истории (необязательное)
  final String? description;

  /// Заблокирована ли история (для будущего)
  final bool isLocked;

  /// Прогресс прохождения (0.0 - 1.0)
  final double progress;

  StoryModel({
    required this.id,
    required this.coverImagePath,
    required this.title,
    this.description,
    this.isLocked = false,
    this.progress = 0.0,
  });

  // Фабричный метод для создания тестовой истории
  factory StoryModel.demo() {
    return StoryModel(
      id: 'demo_1',
      coverImagePath: 'assets/cover_history/demo_story_cover.jpg',
      title: 'Демо-версия',
      description: 'Тайна Саккары',
    );
  }

  // Метод для копирования с изменениями (удобно для обновления)
  StoryModel copyWith({
    String? id,
    String? coverImagePath,
    String? title,
    String? description,
    bool? isLocked,
    double? progress,
  }) {
    return StoryModel(
      id: id ?? this.id,
      coverImagePath: coverImagePath ?? this.coverImagePath,
      title: title ?? this.title,
      description: description ?? this.description,
      isLocked: isLocked ?? this.isLocked,
      progress: progress ?? this.progress,
    );
  }
}