import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:newrozlearning/services/game_session.dart';
import 'package:newrozlearning/widgets/glass_card.dart';
import 'package:newrozlearning/i18n/strings.dart';

class BooksScreen extends StatelessWidget {
  const BooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = GameSessionScope.of(context);
    final uploads = session.uploads
        .where((u) => u.kind == UploadKind.book)
        .toList();
    final builtIn = const [
      ('Kurmanji 101', 'Destpêkê bo kurmancî'),
      ('Grammar Guide', 'Rêberê rêzimanê ya kurmancî'),
      ('Vocabulary Builder', 'Berhevoka peyvan ji asta A1–B1'),
    ];
    final total = builtIn.length + uploads.length;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text(tr(context, 'title.books'))),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        itemCount: total,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index < builtIn.length) {
            final book = builtIn[index];
            return _BuiltInBookCard(title: book.$1, subtitle: book.$2);
          }
          final item = uploads[index - builtIn.length];
          return GlassCard(
            child: ListTile(
              leading: const Icon(Icons.cloud_upload_rounded),
              title: Text(item.name),
              subtitle: Text(DateFormat.yMMMEd().add_Hm().format(item.addedAt)),
              trailing: const Icon(Icons.info_outline_rounded),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '${item.name} — ${item.path ?? 'no file path available'}',
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _BuiltInBookCard extends StatelessWidget {
  const _BuiltInBookCard({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Row(
        children: [
          Container(
            width: 44,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.download_rounded),
            label: Text(tr(context, 'action.download', fallback: 'Download')),
          ),
        ],
      ),
    );
  }
}
