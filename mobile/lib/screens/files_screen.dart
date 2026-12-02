import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Attachments / files shared in chats (mock list).
class FilesScreen extends StatelessWidget {
  const FilesScreen({super.key});

  static const List<({String name, String kind, String size, String date})>
      _files = <({String name, String kind, String size, String date})>[
    (name: 'Lisbon itinerary.pdf', kind: 'pdf', size: '1.2 MB', date: 'Today'),
    (name: 'Morning routine.png', kind: 'image', size: '840 KB', date: 'Today'),
    (name: 'Landlord email draft.docx', kind: 'doc', size: '96 KB', date: 'Yesterday'),
    (name: 'Spanish lesson 4.mp3', kind: 'audio', size: '4.8 MB', date: '2 days ago'),
    (name: 'Birthday ideas.txt', kind: 'doc', size: '12 KB', date: '4 days ago'),
    (name: 'Trip photos.zip', kind: 'archive', size: '18.3 MB', date: '4 days ago'),
    (name: 'Budget spreadsheet.xlsx', kind: 'sheet', size: '210 KB', date: 'Last week'),
    (name: 'Voice note — plan.m4a', kind: 'audio', size: '1.1 MB', date: 'Last week'),
  ];

  IconData _iconFor(String kind) {
    switch (kind) {
      case 'pdf':
        return Icons.picture_as_pdf_outlined;
      case 'image':
        return Icons.image_outlined;
      case 'audio':
        return Icons.audio_file_outlined;
      case 'sheet':
        return Icons.table_chart_outlined;
      case 'archive':
        return Icons.archive_outlined;
      case 'doc':
      default:
        return Icons.description_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Files', style: theme.textTheme.titleLarge),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.upload_outlined),
            tooltip: 'Upload a file',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Uploads are a placeholder in this template.'),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.separated(
        itemCount: _files.length,
        separatorBuilder: (context, index) => Divider(
          height: 1,
          indent: 72,
          color: Theme.of(context).dividerColor.withOpacity(0.4),
        ),
        itemBuilder: (context, index) {
          final file = _files[index];
          return ListTile(
            leading: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(
                _iconFor(file.kind),
                color: theme.colorScheme.primary,
              ),
            ),
            title: Text(
              file.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text('${file.size} · ${file.date}'),
            trailing: const Icon(Icons.more_vert),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Preview of "${file.name}" is not available yet.'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
