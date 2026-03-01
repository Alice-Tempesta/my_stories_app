import 'package:flutter/material.dart';
import '../models/menu_item.dart';
import '../theme/app_theme.dart';

class MenuButton extends StatelessWidget {
  final MenuItem item;
  final bool isSelected;
  final VoidCallback onTap;

  const MenuButton({
    super.key,
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: isSelected ? AppTheme.gold : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.circle, // Временно, потом заменишь на SVG
              color: isSelected ? AppTheme.goldLight : AppTheme.textPrimary,
              size: 24,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            item.label,
            style: TextStyle(
              fontFamily: 'Eirik Raude',
              fontSize: 15.11,
              color: AppTheme.textPrimary,
              height: 16 / 15.11,
            ),
          ),
        ],
      ),
    );
  }
}