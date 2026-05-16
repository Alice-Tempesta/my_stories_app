import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../engine/asset_resolver.dart';
import '../engine/game_state.dart';
import '../engine/story_engine.dart';
import '../engine/story_loader.dart';
import '../engine/story_persistence.dart';
import '../models/story_node_model.dart';
import '../widgets/story_layers/character_layer.dart';
import '../widgets/story_layers/choices_layer.dart';
import '../widgets/story_layers/dialog_box.dart';

class StoryScreen extends StatefulWidget {
  const StoryScreen({super.key});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}
class _StoryScreenState extends State<StoryScreen>
    with WidgetsBindingObserver {
  StoryEngine? _engine;
  String? _currentBackground;
  Node? _node;
  int _dialogIndex = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _init();
  }

  Future<void> _init() async {
    try {
      final episode =
      await EpisodeLoader.load('assets/json/ep1.json');

      String? nodeId;
      Map<String, dynamic>? savedState;

      try {
        (nodeId, savedState) = await StoryPersistence.load();
      } catch (e) {
        debugPrint('SharedPreferences failed: $e');
        // fallback to fresh start
      }

      final engine = StoryEngine(
        episode: episode,
        state: GameState(savedState),
        startNodeOverride: nodeId,
      );

      engine.nodeStream.listen((n) {
        setState(() {
          _node = n;
          _dialogIndex = 0;

          /// ✅ update bg only if node specifies one
          if (n.background != null &&
              n.background!.isNotEmpty) {
            _currentBackground = n.background;
          }
        });
      });

      setState(() {
        _engine = engine;
        _node = engine.currentNode;

        /// first node background logic
        if (_node!.background != null &&
            _node!.background!.isNotEmpty) {
          _currentBackground = _node!.background;
        }
        _loading = false;
      });
    } catch (e, s) {
      debugPrint('INIT ERROR: $e');
      debugPrintStack(stackTrace: s);

      setState(() {
        _loading = false;
      });
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      _engine?.save();
    }
  }

  Future<bool> _onWillPop() async {
    await _engine?.save();
    return true;
  }

  void _next() {
    if (_node == null) return;

    if (_dialogIndex < _node!.dialog.length - 1) {
      setState(() => _dialogIndex++);
      return;
    }

    if (_node!.choices != null) return;

    _engine?.next();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _engine?.save();
    _engine?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // if (_loading || _node == null) {
    //   return const Scaffold(
    //     body: Center(child: CircularProgressIndicator()),
    //   );
    // }

    if (_node == null) {
      return const Scaffold(
        body: Center(
          child: Text('INIT FAILED'),
        ),
      );}
    final dialog = _node!.dialog.isNotEmpty
        ? _node!.dialog[_dialogIndex]
        : null;

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        body: GestureDetector(
          onTap: _next,
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  AssetResolver.bg(_currentBackground),
                  fit: BoxFit.cover,
                )
              ),

              if (_node?.characters != null)
                if (_node!.characters.isNotEmpty)
                  CharacterLayer(node: _node!),

              if (dialog != null)
                Align(
                  alignment: Alignment.bottomCenter,
                  child: DialogBox(dialog: dialog),
                ),

              if (_node!.choices != null &&
                  _dialogIndex == _node!.dialog.length - 1)
                ChoicesOverlay(
                  choices: _engine!.availableChoices(),
                  onSelect: _engine!.choose,
                ),
              Positioned(
                top: 0,
                left: 0,
                child: SafeArea(
                  // child: Padding(
                    // padding: const EdgeInsets.all(8),
                    child: IconButton(
                      icon: Image.asset("assets/icons/back.png"),
                      onPressed: () async {
                        await _engine?.save(); // ✅ save before leaving
                        if (mounted) {
                          Navigator.of(context).pop();
                        }
                      },
                    ),
                  ),
                ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class BackButton extends StatelessWidget {
  final VoidCallback onPressed;

  const BackButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black54,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: const Padding(
          padding: EdgeInsets.all(10),
          child: Icon(
            Icons.arrow_back,
            color: Colors.white,
            size: 24,
          ),
        ),
      ),
    );
  }
}
