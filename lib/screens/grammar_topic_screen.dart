import 'package:flutter/material.dart';
import 'package:newrozlearning/data/grammar_plan.dart';
import 'package:newrozlearning/screens/exam_screen.dart';
import 'package:newrozlearning/widgets/glass_card.dart';
import 'package:newrozlearning/i18n/strings.dart';

class GrammarTopicScreen extends StatelessWidget {
  const GrammarTopicScreen({super.key, required this.topic});
  final GrammarTopic topic;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text(topic.title)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        children: [
          GlassCard(
            radius: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(topic.description),
                const SizedBox(height: 12),
                for (final b in topic.bullets)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle_outline, size: 18),
                        const SizedBox(width: 8),
                        Expanded(child: Text(b)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          if (topic.verbs != null) ...[
            const SizedBox(height: 16),
            GlassCard(
              radius: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr(context, 'verbs.common', fallback: 'Common Verbs'),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [for (final v in topic.verbs!) _verbChip(v)],
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ExamScreen(
                    title: '${tr(context, 'action.startExam')}: ${topic.title}',
                    questions: topic.exam,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.quiz_rounded),
            label: Text(tr(context, 'action.startExam')),
          ),
        ],
      ),
    );
  }

  Widget _verbChip(VerbEntry v) {
    return Chip(
      label: Text('${v.ku} — ${v.ar} / ${v.en}'),
      backgroundColor: Colors.white.withOpacity(0.08),
      side: BorderSide(color: Colors.white.withOpacity(0.18)),
    );
  }
}
