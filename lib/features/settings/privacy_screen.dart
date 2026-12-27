import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';

/// What the app does with the user's data. The App Store requires this inside
/// the app too. Keep it in line with `store/privacy-policy.html`.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.privacy)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Text(
            l10n.privacyText,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ),
    );
  }
}
