import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:newrozlearning/data/stories_data.dart';
import 'package:newrozlearning/screens/exam_screen.dart';
import 'package:newrozlearning/services/game_session.dart';
import 'package:newrozlearning/widgets/glass_card.dart';
import 'package:newrozlearning/i18n/strings.dart';

class StoriesListScreen extends StatelessWidget {
  const StoriesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = GameSessionScope.of(context);
    final uploads = session.uploads
        .where((u) => u.kind == UploadKind.story)
        .toList();
    final total = storyLessons.length + uploads.length;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text(tr(context, 'title.stories'))),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        itemCount: total,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index < storyLessons.length) {
            return _BuiltInStoryCard(lesson: storyLessons[index]);
          }
          final item = uploads[index - storyLessons.length];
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

class _BuiltInStoryCard extends StatelessWidget {
  const _BuiltInStoryCard({required this.lesson});

  final StoryLesson lesson;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_stories_rounded),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  lesson.title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ExamScreen(
                      title: tr(
                        context,
                        'exam.titleFor',
                      ).replaceFirst('{title}', lesson.title),
                      questions: lesson.exam,
                    ),
                  ),
                ),
                icon: const Icon(Icons.quiz_rounded),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(lesson.body, maxLines: 3, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => StoryLessonScreen(lesson: lesson),
                ),
              ),
              child: Text(tr(context, 'action.startLesson')),
            ),
          ),
        ],
      ),
    );
  }
}

class StoryLessonScreen extends StatelessWidget {
  const StoryLessonScreen({super.key, required this.lesson});
  final StoryLesson lesson;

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
                  tr(context, 'title.stories'),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Text(lesson.body),
              ],
            ),
          ),
          const SizedBox(height: 12),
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
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ExamScreen(
                  title: tr(
                    context,
                    'exam.titleFor',
                  ).replaceFirst('{title}', lesson.title),
                  questions: lesson.exam,
                ),
              ),
            ),
            icon: const Icon(Icons.quiz_rounded),
            label: Text(tr(context, 'action.startExam')),
          ),
        ],
      ),
    );
  }
}
