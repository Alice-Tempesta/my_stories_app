import 'package:flutter/cupertino.dart';

import '../../engine/asset_resolver.dart';
import '../../models/character_model.dart';

class CharacterWidget extends StatelessWidget {
  final CharacterModel character;
  final double height;

  const CharacterWidget({
    required this.character,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    if (character.name!.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: height,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          /// 🧍 Base character PNG
          Image.asset(
            AssetResolver.character(
              character.name!,
            ),
            height: height,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) =>
            const SizedBox.shrink(),
          ),

          /// 🙂 Emotion overlay PNG
          Image.asset(
            AssetResolver.emotion(
              character.name!,
              character.emotion,
            ),
            height: height,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) =>
            const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
