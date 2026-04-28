import 'package:my_stories_app/models/story_node_model.dart';

class Episode {
  final Map<String, Node> nodes;
  final String startNode;

  Episode({
    required this.nodes,
    required this.startNode,
  });

  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      nodes: (json['nodes'] as Map<String, dynamic>).map(
        (k, v) => MapEntry(k, Node.fromJson(v)),
      ),
      startNode: json['start_node'],
    );
  }
}
