import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../l10n/generated/app_localizations.dart';
import 'speaker.dart';

/// Reads [text] aloud when tapped.
class SpeakButton extends StatefulWidget {
  const SpeakButton(this.text, {super.key});

  final String text;

  @override
  State<SpeakButton> createState() => _SpeakButtonState();
}

class _SpeakButtonState extends State<SpeakButton> {
  bool _hasSpoken = false;

  @override
  void didUpdateWidget(SpeakButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Don't go on about a step that is over.
    if (widget.text != oldWidget.text) _stop();
  }

  @override
  void dispose() {
    _stop();
    super.dispose();
  }

  void _stop() {
    if (_hasSpoken) unawaited(Speaker.stop());
    _hasSpoken = false;
  }

  Future<void> _speak() async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    _hasSpoken = true;
    final isSpoken = await Speaker.speak(
      widget.text,
      language: l10n.localeName,
    );
    if (isSpoken || !mounted) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.noVoice)));
  }

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: AppLocalizations.of(context).readAloud,
    onPressed: _speak,
    icon: const Icon(Icons.volume_up_outlined),
  );
}
