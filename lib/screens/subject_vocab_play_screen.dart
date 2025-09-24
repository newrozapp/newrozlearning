import 'package:flutter/material.dart';
import 'package:newrozlearning/data/kurmanji_lesson.dart';
import 'package:newrozlearning/data/subject_vocab_data.dart';
import 'package:newrozlearning/screens/exam_screen.dart';
import 'package:newrozlearning/theme/app_theme.dart';
import 'package:newrozlearning/widgets/gamified_header.dart';
import 'package:newrozlearning/i18n/strings.dart';

class SubjectVocabPlayScreen extends StatelessWidget {
  const SubjectVocabPlayScreen({super.key, required this.subject});
  final SubjectVocab subject;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
          children: [
            GamifiedHeader(title: subject.title),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: AppColors.border),
                gradient: const LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [Color(0xFF1F2A42), Color(0xFF1A2236)],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.sports_esports_rounded,
                        color: Colors.lightGreenAccent,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          tr(context, 'play.modeHint'),
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: () => _startExam(context),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text(tr(context, 'action.startExam')),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text('Peyvên bijartî', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            ...subject.words.map((w) => _wordTile(theme, w)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _wordTile(ThemeData theme, VocabEntry entry) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
        color: Colors.white.withOpacity(0.04),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                entry.ku,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(entry.ar, style: const TextStyle(color: Colors.white70)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _tag('EN', entry.en),
              const SizedBox(width: 8),
              _tag('FR', entry.fr),
              const SizedBox(width: 8),
              _tag('DE', entry.de),
            ],
          ),
        ],
      ),
    );
  }

  Widget _tag(String code, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white.withOpacity(0.05),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            code,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white70,
            ),
          ),
          const SizedBox(width: 6),
          Text(text),
        ],
      ),
    );
  }

  void _startExam(BuildContext context) {
    final questions = subject.words
        .map(
          (w) => MCQ(
            question: 'Ma wateya rast a peyvê "${w.ku}" çi ye?',
            options: [w.ar, w.en, w.de, w.fr],
            correctIndex: 0,
          ),
        )
        .toList();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ExamScreen(
          title: tr(
            context,
            'exam.titleFor',
          ).replaceFirst('{title}', subject.title),
          questions: questions,
        ),
      ),
    );
  }
}
