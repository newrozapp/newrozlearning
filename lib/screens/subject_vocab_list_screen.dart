import 'package:flutter/material.dart';
import 'package:newrozlearning/data/subject_vocab_data.dart';
import 'package:newrozlearning/screens/subject_vocab_play_screen.dart';
import 'package:newrozlearning/i18n/strings.dart';
import 'package:newrozlearning/widgets/glass_card.dart';

class SubjectVocabListScreen extends StatelessWidget {
  const SubjectVocabListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text(tr(context, 'menu.subjectVocab'))),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        itemCount: subjectsVocab.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final s = subjectsVocab[i];
          return GlassCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => SubjectVocabPlayScreen(subject: s),
                ),
              );
            },
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: LinearGradient(
                      colors: [
                        Colors.pinkAccent.withOpacity(0.5),
                        Colors.orangeAccent.withOpacity(0.5),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    s.title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const Icon(Icons.play_circle_fill_rounded),
              ],
            ),
          );
        },
      ),
    );
  }
}
