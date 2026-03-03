import 'package:flutter/material.dart'; // Основная библиотека Flutter
import 'exit_screen.dart'; // экраны
import 'relations_screen.dart';
import 'shop_screen.dart';
import 'advertising_screen.dart';
import 'package:flutter_svg/flutter_svg.dart'; // Для работы с SVG иконками
import '../models/resources.dart'; // Модель данных для ресурсов
import 'dart:async'; // Для таймеров

// Класс с константами цветов
class AppColors {
  // Основные цвета
  static const Color background = Color(0xFFFFFFFF);
  static const Color gold = Color(0xFFC59D77);
  static const Color goldLight = Color(0xFFCDA683);
  static const Color goldDark = Color(0xFF735233);
  static const Color beige = Color(0xFFB9A28E);
  static const Color darkGray = Color(0xFF121212);
  static const Color brownGray = Color(0xFF3F3430);
  static const Color darkBrownGray = Color(0xFF312F2F);
  static const Color darkText = Color(0xFF191919);

  // Полупрозрачные варианты
  static Color goldWithOpacity(double opacity) => gold.withOpacity(opacity);
  static Color blackWithOpacity(double opacity) => Colors.black.withOpacity(opacity);
  static Color whiteWithOpacity(double opacity) => Colors.white.withOpacity(opacity);
}

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  int _selectedIndex = 0;
  bool _isMainScreen = true;

  late Resources _resources;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _resources = Resources(Quasar: 123, Chronon: 17);

    // Таймер для восстановления хрононов (каждую минуту)
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
      setState(() {
        _resources.addChronon();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  // Этот метод вызывается каждый раз, когда нужно отрисовать экран
  // BuildContext - информация о том, где находится виджет в дереве
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        // Stack - все дети накладываются друг на друга
        // Первый ребенок будет самым нижним слоем
        children: [
          // Слой 1: Фоновое изображение
          Positioned.fill(
            // Positioned.fill - растягивает ребенка на весь родительский Stack
            child: Image.asset(
              'assets/images/background.jpg',
              fit: BoxFit.cover,// Как картинка должна заполнять пространство
              // cover - обрезать, но заполнить полностью
            ),
          ),

          // Слой 2: Затемнение поверх фона
          Positioned.fill(
            child: Container(
              color: AppColors.blackWithOpacity(0.2),
              // Черный цвет с прозрачностью 20%
            ),
          ),

          // Слой 3: Основной контент (переключаемые экраны)
          IndexedStack(
            // IndexedStack - показывает только одного ребенка по индексу
            index: _selectedIndex,// 0, 1, 2 или 3
            children: const [
              ExitScreen(),
              RelationsScreen(),
              ShopScreen(),
              AdvertisingScreen(),
            ],
          ),

          /*
          // Слой 4: Верхняя панель с ресурсами
          Positioned(
            top: 50, // Отступ сверху 50 пикселей
            left: 20,
            right: 20,
            child: Row(
              // Row - располагает детей горизонтально
              mainAxisAlignment: MainAxisAlignment.spaceBetween, // Равномерно по краям
              children: [
                // Квазар. Левый индикатор
                _buildResourceIndicator(
                  iconPath: 'assets/images/quasar.svg',
                  value: _resources.Quasar,
                  label: 'Квазар',
                ),
                // Хронон. Правый индикатор
                _buildResourceIndicator(
                  iconPath: 'assets/images/chronon.png',
                  value: _resources.Chronon,
                  label: 'Хронон',
                  isTimeResource: true,
                ),
              ],
            ),
          ),

           */
          // Слой 5: Нижнее меню
          Positioned(
            bottom: 0, // Прижимаем к низу
            left: 0,
            right: 0,
            child: _buildBottomMenu(), // Вызываем метод, который строит меню
          ),
        ],
      ),
    );
  }

  Widget _buildBottomMenu() {
    return Container(
      height: 110, // Высота меню
      decoration: BoxDecoration(
        // BoxDecoration - для украшения контейнера (цвет, градиент, рамка)
        gradient: LinearGradient(
          // Градиент от верхнего края к нижнему
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.darkGray.withOpacity(0.20), // Почти прозрачный сверху
            AppColors.brownGray.withOpacity(0.90),// Полностью непрозрачный снизу
            AppColors.darkBrownGray,
          ],
        ),
        border: Border(top: BorderSide(color: AppColors.gold, width: 0.9),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,// Равномерное распределение
        children: [
          // Левые пункты (2 шт)
          _buildMenuItem(0, 'Выход'), // Вызываем метод для пункта меню
          _buildMenuItem(1, 'Отношения'),

          // Центральная звездочка
          _buildStarButton(), // Особый метод для звездочки

          // Правые пункты (2 шт)
          _buildMenuItem(2, 'Магазин'),
          _buildMenuItem(3, 'Реклама'),
        ],
      ),
    );
  }

  // Метод для получения пути к иконке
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

  Widget _buildMenuItem(int index, String label) {
    // Проверяем, выбран ли этот пункт
    // _selectedIndex хранит индекс выбранного пункта
    final isSelected = _selectedIndex == index;

    return GestureDetector(
      // GestureDetector - ловит нажатия
      onTap: () {
        // setState - "данные изменились, перерисуй экран"
        setState(() {
          _selectedIndex = index; // Запоминаем выбранный индекс
          _isMainScreen = false; // Мы не на главном экране
        });
      },
      child: Column(
        // Column - располагает детей вертикально
        mainAxisSize: MainAxisSize.min, // Занимаем минимум места по высоте
        children: [
          // Контейнер для иконки
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              gradient: isSelected
                  ? LinearGradient(
                // Если выбран - показываем градиент
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.goldWithOpacity(0.3),
                  Colors.transparent,
                ],
              )
                  : null, // Если не выбран - без градиента
              shape: BoxShape.circle, // Круглая форма
            ),
            child: SvgPicture.asset(
              // Сама иконка из SVG файла
              _getIconPath(index), // Получаем путь к иконке по индексу
              width: 28,
              height: 28,
              color: isSelected ? AppColors.gold : AppColors.beige,
            ),
          ),
          const SizedBox(height: 4), // Просто пустое место высотой 4 пикселя
          Text( // Текст под иконкой
            label,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? AppColors.gold : AppColors.beige,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              shadows: [
                // Тень для текста
                Shadow(
                  color: AppColors.blackWithOpacity(0.3),
                  blurRadius: 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStarButton() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = -1; // -1 означает "главный экран"
          _isMainScreen = true;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Transform.translate - сдвигает ребенка
          Transform.translate(
            offset: const Offset(0, -30), // Поднимаем звездочку вверх
            child: Container(
              width: 90, // Больше чем остальные
              height: 90,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.goldLight,
                    AppColors.goldDark,
                  ],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow( // Тени для кнопки
                    color: AppColors.goldWithOpacity(0.7),
                    blurRadius: 20,
                    spreadRadius: 3,
                  ),
                  BoxShadow(
                    color: AppColors.whiteWithOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: -2,
                  ),
                ],
                border: Border.all(
                  color: AppColors.gold,
                  width: 3,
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
        ],
      ),
    );
  }

  /*
  // индикатор ресурсов
  Widget _buildResourceIndicator({
    // required значит, что параметр обязателен
    required String iconPath, // Путь к иконке
    required int value, // Значение (сколько ресурса)
    required String label,  // Название
    bool isTimeResource = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.whiteWithOpacity(0.95),
            AppColors.whiteWithOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.goldWithOpacity(0.5),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackWithOpacity(0.15),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Иконка
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              iconPath,
              width: 30,
              height: 30,
              fit: BoxFit.cover,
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
          const SizedBox(width: 8),

          // Число
          Text(
            value.toString(),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.darkText,
            ),
          ),

          // Если это хронон - покажем индикатор восстановления
          if (isTimeResource) ...[
            const SizedBox(width: 4),
            Icon(
              Icons.access_time,
              size: 16,
              color: AppColors.gold,
            ),
          ],
        ],
      ),
    );
  }

   */
}