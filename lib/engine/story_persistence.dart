import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StoryPersistence {
  static const key = 'story_save';

  static Future<void> save({
    required String nodeId,
    required Map<String, dynamic> state,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      key,
      json.encode({'node': nodeId, 'state': state}),
    );
  }

  static Future<(dynamic, Map<String, dynamic>?)> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw == null) return (null, null);

    final data = json.decode(raw);
    return (
    data['node'],
    Map<String, dynamic>.from(data['state'] ?? {})
    );
  }
}
