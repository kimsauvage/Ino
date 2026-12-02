import 'package:flutter/material.dart';
import '../widgets/app_icons.dart';

/// Language picker: choose the app language (mock, local only).
class LanguageScreen extends StatelessWidget {
  const LanguageScreen({
    super.key,
    required this.current,
    required this.onSelected,
  });

  final String current;
  final ValueChanged<String> onSelected;

  static const List<({String name, String native, String code})> _languages =
      <({String name, String native, String code})>[
    (name: 'English', native: 'English', code: 'en'),
    (name: 'French', native: 'Français', code: 'fr'),
    (name: 'Spanish', native: 'Español', code: 'es'),
    (name: 'Arabic', native: 'العربية', code: 'ar'),
    (name: 'German', native: 'Deutsch', code: 'de'),
    (name: 'Portuguese', native: 'Português', code: 'pt'),
    (name: 'Italian', native: 'Italiano', code: 'it'),
    (name: 'Dutch', native: 'Nederlands', code: 'nl'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Language', style: theme.textTheme.titleLarge),
      ),
      body: ListView(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Text(
              'The interface language. The agent can already chat '
              'in many languages.',
              style: theme.textTheme.bodySmall,
            ),
          ),
          ..._languages.map((language) {
            final selected = language.name == current;
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.08),
                foregroundColor: theme.colorScheme.primary,
                child: Text(
                  language.code.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              title: Text(language.name),
              subtitle: Text(language.native),
              trailing: selected
                  ? AppIcon(AppIconKind.checkCircle,
                      color: theme.colorScheme.primary,
                    )
                  : null,
              onTap: () {
                onSelected(language.name);
                Navigator.of(context).pop();
              },
            );
          }),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
