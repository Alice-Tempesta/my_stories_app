import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../engine/asset_resolver.dart';
import '../../models/dialog.dart';

class DialogBox extends StatelessWidget {
  final DialogLine dialog;

  const DialogBox({required this.dialog});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 280,
      margin: const EdgeInsets.all(16),
      child: Stack(
        children: [
          /// 🧩 SVG background
          SizedBox.expand(
            child: Image.asset(
              AssetResolver.dialogBg(),
              fit: BoxFit.fill,
            ),
          ),

          /// 💬 Content
          Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (dialog.speaker != null)
                  Text(
                    dialog.speaker!,
                    style: const TextStyle(
                      color: Colors.amber,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                const SizedBox(height: 20),

                Expanded(
                  child: Text(
                    dialog.text,
                    style: const TextStyle(color: Colors.black, fontSize: 19.00),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
