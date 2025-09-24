import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:newrozlearning/i18n/strings.dart';
import 'package:newrozlearning/services/game_session.dart';
import 'package:newrozlearning/theme/app_theme.dart';
import 'package:newrozlearning/widgets/gamified_header.dart';

class UploadsScreen extends StatefulWidget {
  const UploadsScreen({super.key});

  @override
  State<UploadsScreen> createState() => _UploadsScreenState();
}

class _UploadsScreenState extends State<UploadsScreen> {
  bool _working = false;

  Future<void> _pick(BuildContext context, UploadKind kind) async {
    if (_working) return;
    setState(() => _working = true);
    try {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: false,
        type: FileType.custom,
        allowedExtensions: const ['pdf', 'txt', 'epub', 'docx'],
      );
      if (result == null || result.files.isEmpty) return;
      final file = result.files.single;
      final session = GameSessionScope.of(context);
      final item = UploadedItem(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: file.name,
        kind: kind,
        addedAt: DateTime.now(),
        path: file.path,
      );
      session.addUpload(item);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(tr(context, 'uploads.added'))));
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = GameSessionScope.of(context);
    final theme = Theme.of(context);
    final books = session.uploads
        .where((u) => u.kind == UploadKind.book)
        .toList();
    final stories = session.uploads
        .where((u) => u.kind == UploadKind.story)
        .toList();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
          children: [
            GamifiedHeader(title: tr(context, 'nav.uploads')),
            Text(
              tr(context, 'uploads.title'),
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              tr(context, 'uploads.subtitle'),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _working
                        ? null
                        : () => _pick(context, UploadKind.story),
                    icon: const Icon(Icons.menu_book_rounded),
                    label: Text(tr(context, 'uploads.pickStory')),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _working
                        ? null
                        : () => _pick(context, UploadKind.book),
                    icon: const Icon(Icons.library_books_rounded),
                    label: Text(tr(context, 'uploads.pickBook')),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            if (stories.isEmpty && books.isEmpty)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: AppColors.border),
                  color: Colors.white.withOpacity(0.05),
                ),
                child: Text(
                  tr(context, 'uploads.empty'),
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.white70,
                  ),
                ),
              ),
            if (stories.isNotEmpty) ...[
              Text(
                tr(context, 'uploads.type.story'),
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              ...stories.map((item) => _UploadedTile(item: item)).toList(),
              const SizedBox(height: 24),
            ],
            if (books.isNotEmpty) ...[
              Text(
                tr(context, 'uploads.type.book'),
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              ...books.map((item) => _UploadedTile(item: item)).toList(),
            ],
          ],
        ),
      ),
    );
  }
}

class _UploadedTile extends StatelessWidget {
  const _UploadedTile({required this.item});

  final UploadedItem item;

  IconData get _icon => item.kind == UploadKind.book
      ? Icons.menu_book_outlined
      : Icons.auto_stories_outlined;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final added = DateFormat.yMMMEd().add_Hm().format(item.addedAt);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
        color: Colors.white.withOpacity(0.05),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.blueGrey.withOpacity(0.25),
            foregroundColor: Colors.white,
            child: Icon(_icon),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  added,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '${item.name} — ${item.path ?? 'no file path'}',
                  ),
                ),
              );
            },
            icon: const Icon(Icons.info_outline_rounded),
          ),
        ],
      ),
    );
  }
}
