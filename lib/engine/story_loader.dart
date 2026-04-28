import 'dart:convert';
import 'package:flutter/services.dart';

import '../models/episode_model.dart';

class EpisodeLoader {
  static Future<Episode> load(String path) async {
    final jsonString = await rootBundle.loadString(path);
    final jsonMap = json.decode(jsonString);
    return Episode.fromJson(jsonMap);
  }
}
