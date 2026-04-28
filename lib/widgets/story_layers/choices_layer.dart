import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../models/choice_option.dart';

class ChoicesOverlay extends StatelessWidget {
  final List<ChoiceOption> choices;
  final Function(ChoiceOption) onSelect;

  const ChoicesOverlay({
    required this.choices,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        color: Colors.black54,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: choices.map((c) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: ElevatedButton(
                  onPressed: () => onSelect(c),
                  child: Text(c.text),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
