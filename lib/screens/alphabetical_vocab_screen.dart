import 'package:flutter/material.dart';
import 'package:newrozlearning/data/kurmanji_lesson.dart';
import 'package:newrozlearning/widgets/glass_card.dart';
import 'package:newrozlearning/i18n/strings.dart';

class AlphabeticalVocabScreen extends StatelessWidget {
  const AlphabeticalVocabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final letters = _lettersFromVocab();
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text(tr(context, 'title.vocab'))),
      body: GridView.builder(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.1,
        ),
        itemCount: letters.length,
        itemBuilder: (context, i) => _letterTile(context, letters[i]),
      ),
    );
  }

  List<String> _lettersFromVocab() {
    final set = <String>{};
    for (final v in kurmanjiVocabulary) {
      if (v.ku.isEmpty) continue;
      set.add(v.ku[0].toUpperCase());
    }
    final list = set.toList()..sort();
    return list;
  }

  Widget _letterTile(BuildContext context, String letter) {
    return GlassCard(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => VocabByLetterScreen(letter: letter),
          ),
        );
      },
      child: Center(
        child: Text(
          letter,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
        ),
      ),
    );
  }
}

class VocabByLetterScreen extends StatelessWidget {
  const VocabByLetterScreen({super.key, required this.letter});
  final String letter;

  @override
  Widget build(BuildContext context) {
    final items = kurmanjiVocabulary
        .where((v) => v.ku.toUpperCase().startsWith(letter.toUpperCase()))
        .toList();
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text('${tr(context, 'title.vocab')} ($letter)')),
      body: items.isEmpty
          ? Center(
              child: Text(
                tr(
                  context,
                  'empty.noWordsLetter',
                  fallback: 'No words for this letter currently',
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final v = items[i];
                return GlassCard(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        v.ku,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${v.ar} • ${v.en}',
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
