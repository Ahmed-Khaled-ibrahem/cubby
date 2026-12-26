import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';

/// A large home screen button. Without [onTap] it is marked as coming soon.
class HomeAction extends StatelessWidget {
  const HomeAction({
    super.key,
    required this.icon,
    required this.title,
    required this.hint,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String hint;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        enabled: enabled,
        onTap: onTap,
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(hint),
        trailing: enabled
            ? const Icon(Icons.chevron_right)
            : Text(AppLocalizations.of(context).comingSoon),
      ),
    );
  }
}
