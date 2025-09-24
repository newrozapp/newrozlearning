import 'package:flutter/material.dart';
import 'package:newrozlearning/data/grammar_plan.dart';
import 'package:newrozlearning/screens/grammar_topic_screen.dart';
import 'package:newrozlearning/widgets/glass_card.dart';
import 'package:newrozlearning/i18n/strings.dart';

class GrammarPlanScreen extends StatelessWidget {
  const GrammarPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text('${tr(context, 'menu.grammar')} (Kurmanji)')),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        itemCount: grammarPlan.length,
        itemBuilder: (context, index) {
          final t = grammarPlan[index];
          return GlassCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => GrammarTopicScreen(topic: t)),
              );
            },
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Theme.of(
                    context,
                  ).colorScheme.primary.withOpacity(0.3),
                  child: Text('${index + 1}'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.title,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        t.description,
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_left),
              ],
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(height: 12),
      ),
    );
  }
}
