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
import 'exit_screen.dart';  // для showExitDialog
import 'dart:io' show Platform;
import 'package:flutter/services.dart';

/**
 * ГЛАВНЫЙ ЭКРАН ПРИЛОЖЕНИЯ
 *
 * Этот экран является основным и содержит:
 * - Фоновое изображение
 * - Затемнение для читаемости контента
 * - Переключаемые экраны (IndexedStack) - 4 разных экрана (ExitScreen удален!)
 * - Верхнюю панель с ресурсами игрока (Квазар и Хронон)
 * - Нижнее навигационное меню с 5 кнопками
 *
 * Особенности:
 * - Использует Stack для наложения слоев друг на друга
 * - Имеет таймер для автоматического восстановления хрононов
 * - Переключает экраны через IndexedStack по индексу
 * - Кнопка "Выход" показывает диалог подтверждения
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

  /// Таймер для автоматического пополнения хрононов
  late Timer _timer;

  /// Тестовая история для отображения на главном экране
  late StoryModel _demoStory;

  @override
  void initState() {
    super.initState();
    _resources = Resources(Quasar: 1000, Chronon: 3);

    _demoStory = StoryModel(
      id: '1',
      coverImagePath: 'assets/cover_history/demo_story_cover.jpg',
      title: 'Демо-версия',
    );

    _timer = Timer.periodic(const Duration(hours: 1), (timer) {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Stack(
        children: [
          // Фон
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // Затемнение
          Positioned.fill(
            child: Container(
              color: AppTheme.blackWithOpacity(0.2),
            ),
          ),

          // ТЕПЕРЬ ТОЛЬКО 4 ЭКРАНА (ExitScreen удален)
          IndexedStack(
            index: _selectedIndex,
            children: [
              HomeScreen(story: _demoStory),  // индекс 0
              const RelationsScreen(),        // индекс 1
              const ShopScreen(),             // индекс 2
              const AdvertisingScreen(),      // индекс 3
            ],
          ),

          // Верхняя панель ресурсов
          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildResourceIndicator(
                  iconPath: 'assets/images/quasar.svg',
                  value: _resources.Quasar,
                  label: 'Квазар',
                ),
                _buildResourceIndicator(
                  iconPath: 'assets/images/chronon.png',
                  value: _resources.Chronon,
                  label: 'Хронон',
                  isTimeResource: true,
                ),
              ],
            ),
          ),

          // Нижнее меню
          Positioned(
            bottom: 0,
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
   */
  Widget _buildBottomMenu() {
    return Container(
      height: 115,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppTheme.darkGray.withOpacity(0.20),
            AppTheme.brownGray.withOpacity(0.90),
            AppTheme.darkBrownGray,
          ],
        ),
        border: Border(
          top: BorderSide(color: AppTheme.gold, width: 0.9),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // ИНДЕКСЫ ИЗМЕНЕНЫ!
          _buildMenuItem(0, 'Выход', isExitButton: true),     // индекс 0 для иконки выхода
          _buildMenuItem(1, 'Отношения'),                     // индекс 1
          _buildStarButton(),                                  // звезда = НЕ переключает индекс
          _buildMenuItem(2, 'Магазин'),                       // индекс 2
          _buildMenuItem(3, 'Реклама'),                       // индекс 3
        ],
      ),
    );
  }

  /**
   * ВОЗВРАЩАЕТ ПУТЬ К ИКОНКЕ ПО ИНДЕКСУ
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
   */
  Widget _buildMenuItem(int index, String label, {bool isExitButton = false}) {
    // Для кнопки выхода никогда не показываем выделение
    // Для остальных - выделяем если индекс совпадает
    final isSelected = !isExitButton && _selectedIndex == index;

    return GestureDetector(
      onTap: () {
        if (isExitButton) {
          // Если это кнопка выхода - показываем диалог
          showExitDialog(context);
        } else {
          // Иначе переключаем экран
          setState(() {
            _selectedIndex = index;
          });
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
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
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              _getIconPath(index),
              width: 28,
              height: 28,
              color: isSelected ? AppTheme.gold : AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? AppTheme.gold : AppTheme.textPrimary,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              shadows: [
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
   */
  Widget _buildStarButton() {
    final isSelected = _selectedIndex == 0;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = 0;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Transform.translate(
            offset: const Offset(0, -20),
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                gradient: AppTheme.goldGradient,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.goldWithOpacity(0.7),
                    blurRadius: 20,
                    spreadRadius: 3,
                  ),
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
          const SizedBox(height: 4),
        ],
      ),
    );
  }

  /**
   * СТРОИТ ИНДИКАТОР РЕСУРСА
   */
  Widget _buildResourceIndicator({
    required String iconPath,
    required int value,
    required String label,
    bool isTimeResource = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.whiteWithOpacity(0.95),
            AppTheme.whiteWithOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.goldWithOpacity(0.5),
          width: 1,
        ),
        boxShadow: AppTheme.defaultShadow,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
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
          Text(
            value.toString(),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),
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