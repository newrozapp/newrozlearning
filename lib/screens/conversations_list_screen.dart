import 'package:flutter/material.dart';
import 'package:newrozlearning/data/conversations_data.dart';
import 'package:newrozlearning/screens/exam_screen.dart';
import 'package:newrozlearning/widgets/glass_card.dart';
import 'package:newrozlearning/i18n/strings.dart';

class ConversationsListScreen extends StatelessWidget {
  const ConversationsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text(tr(context, 'title.conversation'))),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        itemCount: conversationLessons.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final c = conversationLessons[i];
          return GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.forum_rounded),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        c.title,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => ExamScreen(
                              title: tr(
                                context,
                                'exam.titleFor',
                              ).replaceFirst('{title}', c.title),
                              questions: c.exam,
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.quiz_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...c.lines.take(2).map((l) => Text('${l.speaker}: ${l.text}')),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => ConversationLessonScreen(lesson: c),
                        ),
                      );
                    },
                    child: Text(tr(context, 'action.startLesson')),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class ConversationLessonScreen extends StatelessWidget {
  const ConversationLessonScreen({super.key, required this.lesson});
  final ConversationLesson lesson;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text(lesson.title)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        children: [
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr(context, 'section.conversation'),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                for (final l in lesson.lines)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Text('${l.speaker}: ${l.text}'),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr(context, 'section.vocab'),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                for (final v in lesson.vocab)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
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
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ExamScreen(
                    title: tr(
                      context,
                      'exam.titleFor',
                    ).replaceFirst('{title}', lesson.title),
                    questions: lesson.exam,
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
}
