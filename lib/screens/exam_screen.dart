import 'package:flutter/material.dart';
import 'package:newrozlearning/data/kurmanji_lesson.dart';
import 'package:newrozlearning/widgets/glass_card.dart';
import 'package:newrozlearning/i18n/strings.dart';

class ExamScreen extends StatefulWidget {
  const ExamScreen({super.key, required this.title, required this.questions});

  final String title;
  final List<MCQ> questions;

  @override
  State<ExamScreen> createState() => _ExamScreenState();
}

class _ExamScreenState extends State<ExamScreen> {
  int index = 0;
  int score = 0;
  int? selected;

  @override
  Widget build(BuildContext context) {
    final q = widget.questions[index];
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        child: Column(
          children: [
            GlassCard(
              radius: 22,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr(context, 'exam.question')
                        .replaceFirst('{i}', '${index + 1}')
                        .replaceFirst('{total}', '${widget.questions.length}'),
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    q.question,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ...List.generate(q.options.length, (i) => _option(i, q.options[i])),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: selected == null ? null : _submit,
                    child: Text(
                      index == widget.questions.length - 1
                          ? tr(context, 'exam.finish')
                          : tr(context, 'exam.next'),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _option(int i, String text) {
    final isSelected = selected == i;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: GlassCard(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        onTap: () => setState(() => selected = i),
        child: Row(
          children: [
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? Colors.amber : Colors.white54,
                  width: 2,
                ),
                color: isSelected
                    ? Colors.amber.withOpacity(0.25)
                    : Colors.transparent,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(text)),
          ],
        ),
      ),
    );
  }

  void _submit() {
    final q = widget.questions[index];
    if (selected == q.correctIndex) score++;
    if (index == widget.questions.length - 1) {
      _showResult();
    } else {
      setState(() {
        index++;
        selected = null;
      });
    }
  }

  void _showResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text(tr(context, 'exam.result')),
        content: Text(
          tr(context, 'exam.scored')
              .replaceFirst('{score}', '$score')
              .replaceFirst('{total}', '${widget.questions.length}'),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: Text(tr(context, 'exam.ok')),
          ),
        ],
      ),
    );
  }
}
