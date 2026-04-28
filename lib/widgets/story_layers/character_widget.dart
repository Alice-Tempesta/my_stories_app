import 'package:flutter/cupertino.dart';

import '../../engine/asset_resolver.dart';
import '../../models/character_model.dart';

class CharacterWidget extends StatelessWidget {
  final CharacterModel character;

  const CharacterWidget({required this.character});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 0.5;

    return SizedBox(
      height: height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          /// 🧍 Base character
          if (character.name != null)
            Image.asset(
            AssetResolver.character(character.name!),
            height: height,
            fit: BoxFit.contain,
          ),


          /// 🙂 Emotion overlay
          if (character.emotion != null)
          Image.asset(
            AssetResolver.emotion(
              character.emotion!
            ),
            height: height,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
