import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/menu_item.dart';
import 'menu_button.dart';

class CustomMenu extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const CustomMenu({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: -3,
      bottom: 0,
      child: Container(
        width: MediaQuery.of(context).size.width + 6,
        height: 96.5,
        decoration: BoxDecoration(
          gradient: AppTheme.menuGradient,
          boxShadow: AppTheme.defaultShadow,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(MenuItem.items.length, (index) {
            return MenuButton(
              item: MenuItem.items[index],
              isSelected: selectedIndex == index,
              onTap: () => onItemTapped(index),
            );
          }),
        ),
      ),
    );
  }
}