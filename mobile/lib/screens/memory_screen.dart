import 'package:flutter/material.dart';
import '../widgets/app_icons.dart';

import '../theme/app_theme.dart';

/// What the agent remembers about the user (mock, local only).
class MemoryScreen extends StatefulWidget {
  const MemoryScreen({super.key});

  @override
  State<MemoryScreen> createState() => _MemoryScreenState();
}

class _MemoryScreenState extends State<MemoryScreen> {
  final List<String> _facts = <String>[
    'Name: Amine',
    'Lives in Casablanca',
    'Learning Spanish',
    'Prefers short, direct answers',
    'Planning a trip to Lisbon',
    'Works on real estate projects',
  ];

  Future<void> _addFact() async {
    final controller = TextEditingController();
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add a memory'),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'e.g. Prefers morning meetings',
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
    if (saved == true && controller.text.trim().isNotEmpty) {
      setState(() => _facts.add(controller.text.trim()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Memory', style: theme.textTheme.titleLarge),
        actions: <Widget>[
          IconButton(
            icon: const AppIcon(AppIconKind.plus),
            tooltip: 'Add a memory',
            onPressed: _addFact,
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Text(
              'Ino uses these saved facts to personalize answers. '
              'Delete anything you do not want it to remember.',
              style: theme.textTheme.bodySmall,
            ),
          ),
          Expanded(
            child: _facts.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          AppIcon(AppIconKind.brain,
                            size: 56,
                            color: theme.colorScheme.primary.withValues(alpha: 0.4),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No memories yet',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Tap + to add the first one.',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    itemCount: _facts.length,
                    separatorBuilder: (context, index) => Divider(
                      height: 1,
                      indent: 72,
                      color: Theme.of(context).dividerColor.withValues(alpha: 0.4),
                    ),
                    itemBuilder: (context, index) {
                      final fact = _facts[index];
                      return Dismissible(
                        key: ValueKey<String>(fact),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          color: DesignTokens.error,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const AppIcon(AppIconKind.trash,
                            color: DesignTokens.onAccent,
                          ),
                        ),
                        onDismissed: (_) {
                          setState(() => _facts.removeAt(index));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Memory deleted.'),
                            ),
                          );
                        },
                        child: ListTile(
                          leading: Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary.withValues(alpha: 0.08),
                              borderRadius:
                                  BorderRadius.circular(DesignTokens.radiusMd),
                            ),
                            child: AppIcon(AppIconKind.brain,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          title: Text(fact),
                          trailing: IconButton(
                            icon: const AppIcon(AppIconKind.trash),
                            tooltip: 'Delete this memory',
                            onPressed: () {
                              setState(() => _facts.removeAt(index));
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addFact,
        icon: const AppIcon(AppIconKind.plus),
        label: const Text('Add memory'),
      ),
    );
  }
}
