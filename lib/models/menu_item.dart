class MenuItem {
  final String label;
  final String iconPath;
  final double left;
  final double top;

  const MenuItem({
    required this.label,
    required this.iconPath,
    required this.left,
    required this.top,
  });

  static const List<MenuItem> items = [
    MenuItem(
      label: 'Выход',
      iconPath: 'assets/icons/exit.svg',
      left: 17,
      top: 823,
    ),
    MenuItem(
      label: 'Отношения',
      iconPath: 'assets/icons/relations.svg',
      left: 69,
      top: 823,
    ),
    MenuItem(
      label: 'Магазин',
      iconPath: 'assets/icons/shop.svg',
      left: 268,
      top: 824,
    ),
    MenuItem(
      label: 'Реклама',
      iconPath: 'assets/icons/advertising.svg',
      left: 331,
      top: 824,
    ),
  ];
}