import 'package:flutter/material.dart';
import 'relations_screen.dart';
import 'shop_screen.dart';
import 'advertising_screen.dart';
import 'home_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/resources.dart';
import '../models/story_model.dart';
import 'dart:async';
import '../theme/app_theme.dart';
import 'exit_screen.dart'; // для showExitDialog

/**
 * ГЛАВНЫЙ ЭКРАН ПРИЛОЖЕНИЯ
 *
 * Этот экран является основным и содержит:
 * - Фоновое изображение
 * - Затемнение для читаемости контента
 * - Переключаемые экраны (IndexedStack) - 4 экрана (ExitScreen теперь диалог!)
 * - Верхнюю панель с ресурсами игрока (Квазар и Хронон)
 * - Нижнее навигационное меню с 5 кнопками
 *
 * Особенности:
 * - Использует Stack для наложения слоев друг на друга
 * - Имеет таймер для автоматического восстановления хрононов
 * - Кнопка "Выход" теперь показывает диалог подтверждения
 */
class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  /// Индекс текущего выбранного экрана в IndexedStack
  /// 0 - HomeScreen (главный экран с историей)
  /// 1 - RelationsScreen (экран отношений)
  /// 2 - ShopScreen (экран магазина)
  /// 3 - AdvertisingScreen (экран рекламы)
  int _selectedIndex = 0;

  /// Ресурсы игрока (Квазар и Хронон)
  late Resources _resources;

  /// Таймер для автоматического пополнения хрононов каждую минуту
  late Timer _timer;

  /// Тестовая история для отображения на главном экране
  late StoryModel _demoStory;

  /**
   * initState - вызывается один раз при создании виджета
   * Здесь мы инициализируем все данные:
   * - Ресурсы игрока
   * - Тестовую историю
   * - Таймер для хрононов
   */
  @override
  void initState() {
    super.initState();
    _resources = Resources(Quasar: 1000, Chronon: 3);

    // Создаем тестовую историю с путем к картинке
    _demoStory = StoryModel(
      id: '1',
      coverImagePath: 'assets/cover_history/demo_story_cover.jpg',
      title: 'Демо-версия',
    );

    // Таймер срабатывает каждую минуту для восстановления хрононов
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
      setState(() {
        _resources.addChronon(); // Добавляем 1 хронон
      });
    });
  }

  /**
   * dispose - вызывается при уничтожении виджета
   * Здесь мы освобождаем ресурсы (останавливаем таймер)
   */
  @override
  void dispose() {
    _timer.cancel(); // Останавливаем таймер, чтобы не было утечки памяти
    super.dispose();
  }

  /**
   * build - главный метод, который строит интерфейс
   * Вызывается каждый раз при setState или при изменении размеров
   */
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Stack(
        // Stack - все дочерние виджеты накладываются друг на друга
        // Первый в списке - самый нижний слой
        children: [
          // СЛОЙ 1: Фоновое изображение (самый нижний)
          Positioned.fill(
            // Positioned.fill - растягивает ребенка на весь Stack
            child: Image.asset(
              'assets/images/background.jpg',
              fit: BoxFit.cover, // Растягиваем, сохраняя пропорции
            ),
          ),

          // СЛОЙ 2: Затемнение поверх фона
          Positioned.fill(
            child: Container(
              color: AppTheme.blackWithOpacity(0.2), // 20% черного цвета
            ),
          ),

          // СЛОЙ 3: Переключаемые экраны
          IndexedStack(
            index: _selectedIndex, // Показываем только один экран по индексу
            children: [
              // Индекс 0: Главный экран с историей
              HomeScreen(story: _demoStory),
              // Индекс 1: Отношения (заглушка)
              const RelationsScreen(),
              // Индекс 2: Магазин (заглушка)
              const ShopScreen(),
              // Индекс 3: Реклама (заглушка)
              const AdvertisingScreen(),
              // ExitScreen БОЛЬШЕ НЕ ЭКРАН, а диалог!
            ],
          ),

          // СЛОЙ 4: Верхняя панель с ресурсами
          Positioned(
            top: 50,  // Отступ от верхнего края 50px
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, // Равномерно по краям
              children: [
                // Индикатор Квазара (слева)
                _buildResourceIndicator(
                  iconPath: 'assets/images/quasar.svg',
                  value: _resources.Quasar,
                  label: 'Квазар',
                ),
                // Индикатор Хронона (справа)
                _buildResourceIndicator(
                  iconPath: 'assets/images/chronon.png',
                  value: _resources.Chronon,
                  label: 'Хронон',
                  isTimeResource: true, // Показываем иконку часов
                ),
              ],
            ),
          ),

          // СЛОЙ 5: Нижнее навигационное меню (самый верхний слой)
          Positioned(
            bottom: 0,   // Прижимаем к нижнему краю
            left: 0,
            right: 0,
            child: _buildBottomMenu(),
          ),
        ],
      ),
    );
  }

  /**
   * СТРОИТ НИЖНЕЕ МЕНЮ
   *
   * Создает контейнер с градиентом, рамкой и 5 кнопками:
   * - Выход (теперь открывает диалог)
   * - Отношения
   * - Центральная звезда (Главный экран)
   * - Магазин
   * - Реклама
   *
   * @return Widget - готовое нижнее меню
   */
  Widget _buildBottomMenu() {
    return Container(
      height: 115, // Высота меню
      decoration: BoxDecoration(
        // Градиент от полупрозрачного к непрозрачному
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppTheme.darkGray.withOpacity(0.20),
            AppTheme.brownGray.withOpacity(0.90),
            AppTheme.darkBrownGray,
          ],
        ),
        // Верхняя золотая обводка
        border: Border(
          top: BorderSide(color: AppTheme.gold, width: 0.9),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Равномерное распределение
        children: [
          // Кнопка Выход (индекс 0 для иконки, но НЕ переключает экран)
          _buildMenuItem(0, 'Выход', isExitButton: true),
          // Кнопка Отношения (индекс 1)
          _buildMenuItem(1, 'Отношения'),
          // Центральная звезда (возврат на главный экран)
          _buildStarButton(),
          // Кнопка Магазин (индекс 2)
          _buildMenuItem(2, 'Магазин'),
          // Кнопка Реклама (индекс 3)
          _buildMenuItem(3, 'Реклама'),
        ],
      ),
    );
  }

  /**
   * ВОЗВРАЩАЕТ ПУТЬ К ИКОНКЕ ПО ИНДЕКСУ
   *
   * @param index - индекс пункта меню (0-3)
   * @return String - путь к SVG файлу иконки
   */
  String _getIconPath(int index) {
    switch (index) {
      case 0:
        return 'assets/icons/exit.svg';
      case 1:
        return 'assets/icons/relations.svg';
      case 2:
        return 'assets/icons/shop.svg';
      case 3:
        return 'assets/icons/advertising.svg';
      default:
        return 'assets/icons/exit.svg';
    }
  }

  /**
   * СТРОИТ ОТДЕЛЬНЫЙ ПУНКТ МЕНЮ
   *
   * @param index - индекс пункта (0-3)
   * @param label - текст под иконкой
   * @param isExitButton - флаг, указывающий что это кнопка выхода
   * @return Widget - готовый пункт меню
   */
  Widget _buildMenuItem(int index, String label, {bool isExitButton = false}) {
    // Для кнопки выхода никогда не показываем выделение
    // Для остальных - выделяем если индекс совпадает с выбранным
    final isSelected = !isExitButton && _selectedIndex == index;

    return GestureDetector(
      onTap: () {
        if (isExitButton) {
          // Если это кнопка выхода - показываем диалог подтверждения
          showExitDialog(context);
        } else {
          // Иначе переключаем экран
          setState(() {
            _selectedIndex = index;
          });
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min, // Занимаем минимум места по высоте
        children: [
          // Контейнер для иконки (круглая форма)
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              // Если пункт выбран - добавляем золотой градиент
              gradient: isSelected
                  ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.goldWithOpacity(0.3),
                  Colors.transparent,
                ],
              )
                  : null,
              shape: BoxShape.circle, // Круглая форма
            ),
            // Сама иконка
            child: SvgPicture.asset(
              _getIconPath(index),
              width: 28,
              height: 28,
              color: isSelected ? AppTheme.gold : AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 4), // Отступ между иконкой и текстом
          // Текст под иконкой
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? AppTheme.gold : AppTheme.textPrimary,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              shadows: [
                // Тень для лучшей читаемости
                Shadow(
                  color: AppTheme.blackWithOpacity(0.3),
                  blurRadius: 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /**
   * СТРОИТ КНОПКУ-ЗВЕЗДУ (возврат на главный экран)
   *
   * Особенности:
   * - Больше обычных кнопок (100x100)
   * - Выступает вверх за границы меню (сдвиг -20px)
   * - Имеет особое свечение (две тени)
   * - Меняет обводку при выборе
   *
   * @return Widget - кнопка звезды
   */
  Widget _buildStarButton() {
    final isSelected = _selectedIndex == 0;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = 0; // Переключаем на главный экран
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Transform.translate - сдвигаем виджет
          Transform.translate(
            offset: const Offset(0, -20), // Сдвигаем на 20px вверх
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                gradient: AppTheme.goldGradient, // Золотой градиент
                shape: BoxShape.circle,
                boxShadow: [
                  // Внешнее золотое свечение
                  BoxShadow(
                    color: AppTheme.goldWithOpacity(0.7),
                    blurRadius: 20,
                    spreadRadius: 3,
                  ),
                  // Внутреннее белое свечение
                  BoxShadow(
                    color: AppTheme.whiteWithOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: -2,
                  ),
                ],
                border: Border.all(
                  color: isSelected ? Colors.white : AppTheme.gold,
                  width: isSelected ? 4 : 3,
                ),
              ),
              child: SvgPicture.asset(
                'assets/icons/star.svg',
                width: 35,
                height: 35,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 4), // Отступ снизу
        ],
      ),
    );
  }

  /**
   * СТРОИТ ИНДИКАТОР РЕСУРСА (Квазар или Хронон)
   *
   * Создает красивый контейнер с:
   * - Иконкой ресурса
   * - Числовым значением
   * - Опциональной иконкой часов для хронона
   *
   * @param iconPath - путь к иконке ресурса
   * @param value - количество ресурса
   * @param label - название ресурса
   * @param isTimeResource - является ли хрононом (показывает часики)
   * @return Widget - готовый индикатор
   */
  Widget _buildResourceIndicator({
    required String iconPath,
    required int value,
    required String label,
    bool isTimeResource = false,
  }) {
    return Container(
      // Внутренние отступы: слева/справа 12px, сверху/снизу 6px
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        // Белый градиент для фона
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.whiteWithOpacity(0.95),
            AppTheme.whiteWithOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(20), // Скругление углов
        // Золотая обводка
        border: Border.all(
          color: AppTheme.goldWithOpacity(0.5),
          width: 1,
        ),
        boxShadow: AppTheme.defaultShadow, // Тень
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min, // Минимальная ширина по содержимому
        children: [
          // Иконка ресурса со скругленными углами
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              iconPath,
              width: 30,
              height: 30,
              fit: BoxFit.cover,
              // Если картинка не загрузилась - показываем заглушку
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 30,
                  height: 30,
                  color: Colors.grey[300],
                  child: const Icon(Icons.image_not_supported, size: 16),
                );
              },
            ),
          ),
          const SizedBox(width: 8), // Отступ

          // Значение ресурса (число)
          Text(
            value.toString(),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),

          // Если это хронон - добавляем иконку часов
          if (isTimeResource) ...[
            const SizedBox(width: 4),
            Icon(
              Icons.access_time,
              size: 16,
              color: AppTheme.gold,
            ),
          ],
        ],
      ),
    );
  }
}