class AssetResolver {
  static String bg(String? key) =>
      key == null
          ? 'assets/background/cover_egypt.jpg'
          : 'assets/background/$key';

  /// 🧍 base character sprite
  static String character(String name) =>
      'assets/characters/$name.png';

  /// 🙂 emotion overlay
  static String emotion(String emotion) =>
      'assets/emotion/$emotion.png';

  static String dialogBg() => 'assets/icons/dialog.png';
}
