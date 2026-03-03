import 'package:flutter/material.dart';
import 'dart:io' show Platform, exit;
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';

/**
 * ДИАЛОГ ВЫХОДА ИЗ ПРИЛОЖЕНИЯ
 *
 * ПОЧЕМУ ДИАЛОГ, А НЕ ЭКРАН:
 * - Диалог не создает отдельный экран в IndexedStack
 * - Не нужно думать о навигации и возврате назад
 * - Просто закрывается и все
 * - Выглядит как всплывающее окно поверх текущего экрана
 *
 * ЧТО ДЕЛАЕТ:
 * 1. Показывает вопрос "Выйти из приложения?"
 * 2. Кнопка "Остаться" - просто закрывает диалог
 * 3. Кнопка "Выйти" - закрывает приложение
 */
void showExitDialog(BuildContext context) {
  showDialog(
    context: context,
    // barrierDismissible - можно ли закрыть диалог нажатием вне его
    // false = нельзя, пользователь ДОЛЖЕН нажать на одну из кнопок
    barrierDismissible: false,

    // barrierColor - цвет затемнения позади диалога
    barrierColor: Colors.black.withOpacity(0.7),

    builder: (BuildContext context) {
      return Dialog(
        // Убираем стандартную подложку Dialog'а
        backgroundColor: Colors.transparent,
        elevation: 0, // убираем тень
        child: _buildDialogContent(context),
      );
    },
  );
}

/**
 * Строит содержимое диалога
 * Вынесено в отдельную функцию для читаемости
 */
Widget _buildDialogContent(BuildContext context) {
  return Container(
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      // Градиент как у нижнего меню
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppTheme.darkGray.withOpacity(0.95),
          AppTheme.darkBrownGray,
        ],
      ),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: AppTheme.gold,
        width: 2,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.5),
          blurRadius: 20,
          spreadRadius: 5,
        ),
      ],
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min, // минимальная высота
      children: [
        // ========== ИКОНКА ==========
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.gold.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.exit_to_app,
            size: 48,
            color: AppTheme.gold,
          ),
        ),

        const SizedBox(height: 20),

        // ========== ТЕКСТ ==========
        Text(
          'Выйти из приложения?',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppTheme.gold,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          'Вы уверены, что хотите закрыть приложение?',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            color: Colors.white70,
          ),
        ),

        const SizedBox(height: 30),

        // ========== КНОПКИ ==========
        Row(
          children: [
            // КНОПКА "ОСТАТЬСЯ"
            Expanded(
              child: _buildDialogButton(
                label: 'Остаться',
                onTap: () {
                  Navigator.of(context).pop(); // просто закрыть диалог
                },
                isPrimary: false,
              ),
            ),

            const SizedBox(width: 16),

            // КНОПКА "ВЫЙТИ"
            Expanded(
              child: _buildDialogButton(
                label: 'Выйти',
                onTap: () {
                  _exitApp(); // закрыть приложение
                },
                isPrimary: true,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

/**
 * Строит кнопку для диалога
 */
Widget _buildDialogButton({
  required String label,
  required VoidCallback onTap,
  required bool isPrimary,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        gradient: isPrimary
            ? LinearGradient(
          colors: [
            AppTheme.goldLight,
            AppTheme.goldDark,
          ],
        )
            : null,
        color: isPrimary ? null : Colors.transparent,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: isPrimary ? Colors.transparent : AppTheme.gold,
          width: 1.5,
        ),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: isPrimary ? Colors.white : AppTheme.gold,
          ),
        ),
      ),
    ),
  );
}

/**
 * Закрывает приложение (Android и iOS)
 */
void _exitApp() {
  if (Platform.isAndroid) {
    SystemNavigator.pop(); // для Android
  } else if (Platform.isIOS) {
    exit(0); // для iOS
  }
}