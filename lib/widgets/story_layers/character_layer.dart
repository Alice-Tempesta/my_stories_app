import 'package:flutter/cupertino.dart';

import '../../models/story_node_model.dart';
import 'character_widget.dart';

class CharacterLayer extends StatelessWidget {
  final Node node;

  const CharacterLayer({
    required this.node,
  });

  static const _mainCharacter = 'leila';

  @override
  Widget build(BuildContext context) {
    final chars = node.characters;

    /// no characters → render nothing
    if (chars.isEmpty) {
      return const SizedBox.shrink();
    }

    final screenWidth =
        MediaQuery.of(context).size.width;

    final characterHeight =
        MediaQuery.of(context).size.height * 0.5;

    /// split characters
    final leilaCharacters = chars.where(
          (c) =>
      c.name!.toLowerCase().contains(_mainCharacter)
    );

    final otherCharacters = chars.where(
          (c) =>
              !c.name!.toLowerCase().contains(_mainCharacter)
    ).toList();

    return Stack(
      clipBehavior: Clip.none,
      children: [
        /// ✅ Leila always left
        ...leilaCharacters.map(
              (character) => Positioned(
            bottom: 250,
            left: 0,
            child: CharacterWidget(
              character: character,
              height: characterHeight,
            ),
          ),
        ),

        /// ✅ Other characters distributed right side
        ...otherCharacters.asMap().entries.map(
              (entry) {
            final index = entry.key;
            final character = entry.value;

            final rightOffset =
                -screenWidth * 0.08 +
                    (index * screenWidth * 0.18);

            return Positioned(
              bottom: 250,
              right: rightOffset,
              child: CharacterWidget(
                character: character,
                height: characterHeight,
              ),
            );
          },
        ),
      ],
    );
  }
}
