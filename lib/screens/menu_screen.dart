import 'package:flutter/material.dart';
import 'exit_screen.dart';
import 'relations_screen.dart';
import 'shop_screen.dart';
import 'advertising_screen.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF), // белый фон
      body: Stack(
        children: [
          // Отображаем нужный экран в зависимости от выбранного пункта
          IndexedStack(
            index: _selectedIndex,
            children: const [
              ExitScreen(),
              RelationsScreen(),
              ShopScreen(),
              AdvertisingScreen(),
            ],
          ),

          // Ресурсы
          Positioned(
            top: 50,
            left: 20,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Хрононы',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF191919),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Квазары',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF000000),
                    ),
                  ),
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

  Widget _buildMenuItem(int index, String label, IconData icon) {
    final isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFC59D77).withOpacity(0.2) : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: isSelected
                  ? const Color(0xFFC59D77)  // золотой когда выбран
                  : const Color(0xFFB9A28E), // серый когда не выбран
              size: 28,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isSelected
                  ? const Color(0xFFC59D77)
                  : const Color(0xFFB9A28E),
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomMenu() {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF121212).withOpacity(0.95),
            const Color(0xFF3F3430).withOpacity(0.98),
            const Color(0xFF312F2F),
          ],
        ),
        border: const Border(
          top: BorderSide(color: Color(0xFFC59D77), width: 0.5),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildMenuItem(0, 'Выход', Icons.exit_to_app),
          _buildMenuItem(1, 'Отношения', Icons.favorite),
          _buildMenuItem(2, 'Магазин', Icons.store),
          _buildMenuItem(3, 'Реклама', Icons.campaign),
        ],
      ),
    );
  }
}