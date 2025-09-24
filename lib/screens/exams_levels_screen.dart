import 'package:flutter/material.dart';
import 'package:newrozlearning/data/exam_banks.dart';
import 'package:newrozlearning/screens/exam_screen.dart';
import 'package:newrozlearning/widgets/glass_card.dart';
import 'package:newrozlearning/i18n/strings.dart';

class ExamsLevelsScreen extends StatelessWidget {
  const ExamsLevelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text(tr(context, 'title.exams'))),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        itemCount: levelExams.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final l = levelExams[i];
          return GlassCard(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    ExamScreen(title: l.title, questions: l.questions),
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(child: Text(l.id)),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l.title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const Icon(Icons.chevron_left),
              ],
            ),
          );
        },
      ),
    );
  }
}
