import 'package:flutter/material.dart';
import 'package:newrozlearning/data/kurmanji_alphabet_data.dart';
import 'package:newrozlearning/widgets/glass_card.dart';
import 'package:newrozlearning/services/tts_service.dart';
import 'package:newrozlearning/i18n/strings.dart';

class LetterDetailScreen extends StatefulWidget {
  const LetterDetailScreen({super.key, required this.letter});
  final KurmanjiLetter letter;

  @override
  State<LetterDetailScreen> createState() => _LetterDetailScreenState();
}

class _LetterDetailScreenState extends State<LetterDetailScreen> {
  final TtsService _tts = TtsService();

  @override
  void dispose() {
    _tts.dispose();
    super.dispose();
  }

  Future<void> _playLesson() async {
    await _tts.speak('${widget.letter.upper}${widget.letter.lower}');
    await _tts.speak(widget.letter.word);
    await _tts.speak(widget.letter.sentence);
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.letter;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text('Letter ${l.upper}${l.lower}')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        children: [
          GlassCard(
            radius: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  '${l.upper}${l.lower}',
                  style: const TextStyle(
                    fontSize: 52,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => _tts.speak('${l.upper}${l.lower}'),
                      icon: const Icon(Icons.volume_up_rounded),
                      label: Text(tr(context, 'listen')), // listen to letter
                    ),
                    FilledButton.icon(
                      onPressed: _playLesson,
                      icon: const Icon(Icons.play_circle_fill_rounded),
                      label: Text(tr(context, 'alphabet.play_all')),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          GlassCard(
            radius: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(tr(context, 'alphabet.exampleWord')),
                    TextButton.icon(
                      onPressed: () => _tts.speak(l.word),
                      icon: const Icon(Icons.volume_up_rounded, size: 18),
                      label: Text(tr(context, 'listen')),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _Box(text: l.word),
              ],
            ),
          ),
          const SizedBox(height: 16),
          GlassCard(
            radius: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(tr(context, 'alphabet.exampleSentence')),
                    TextButton.icon(
                      onPressed: () => _tts.speak(l.sentence),
                      icon: const Icon(Icons.volume_up_rounded, size: 18),
                      label: Text(tr(context, 'listen')),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _Box(text: l.sentence),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Box extends StatelessWidget {
  const _Box({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24),
      ),
      child: Text(text),
    );
  }
}
