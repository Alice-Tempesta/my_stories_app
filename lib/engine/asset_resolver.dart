class AssetResolver {
  static const _png = '.png';

  static String bg(String? key) {
    if (key == null || key.isEmpty) {
      return 'assets/background/cover_egypt.jpg';
    }

    return 'assets/background/$key';
  }

  /// 🧍 base character sprite
  static String character(String name) =>
      'assets/characters/$name.png';

  /// 🙂 emotion overlay
  static String emotion(String name, String? emotion) =>
      'assets/emotion/$emotion.png';

  static String dialogBg() => 'assets/icons/dialog.png';
}
