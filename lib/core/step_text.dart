import 'package:material_ui/material_ui.dart';

import 'speak_button.dart';

/// What to do now, with a button that reads it aloud.
class StepText extends StatelessWidget {
  const StepText({super.key, required this.label, required this.text});

  /// A short line above the text, such as the number of the step.
  final String label;
  final String text;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 16, end: 4),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(label, style: styles.labelLarge),
                Text(text, style: styles.titleMedium),
              ],
            ),
          ),
          SpeakButton(text),
        ],
      ),
    );
  }
}
