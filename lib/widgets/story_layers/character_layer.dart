import 'package:flutter/cupertino.dart';

import '../../models/story_node_model.dart';
import 'character_widget.dart';

class CharacterLayer extends StatelessWidget {
  final Node node;

  const CharacterLayer({required this.node});

  @override
  Widget build(BuildContext context) {
    final chars = node.characters;

    return Stack(
      children: chars.map((c) {
        return Positioned(
          bottom: 100,
          left: c.position == 'left' ? 20 : null,
          right: c.position == 'right' ? 20 : null,
          child: CharacterWidget(character: c),
        );
      }).toList(),
    );
  }
}
