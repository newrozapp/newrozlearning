import 'package:flutter/material.dart';
import 'package:newrozlearning/widgets/glass_card.dart';
import 'package:newrozlearning/data/kurmanji_alphabet_data.dart';
import 'package:newrozlearning/services/tts_service.dart';
import 'package:newrozlearning/screens/letter_detail_screen.dart';
import 'package:newrozlearning/i18n/strings.dart';

class KurdishAlphabetScreen extends StatefulWidget {
  const KurdishAlphabetScreen({super.key});

  @override
  State<KurdishAlphabetScreen> createState() => _KurdishAlphabetScreenState();
}

class _KurdishAlphabetScreenState extends State<KurdishAlphabetScreen> {
  final TtsService _tts = TtsService();
  bool _playingAll = false;

  @override
  void dispose() {
    _tts.dispose();
    super.dispose();
  }

  Future<void> _playAll() async {
    if (_playingAll) {
      await _tts.stop();
      setState(() => _playingAll = false);
      return;
    }
    setState(() => _playingAll = true);
    for (final l in kurmanjiAlphabet) {
      if (!_playingAll) break;
      await _tts.speak('${l.upper}${l.lower}');
      if (!_playingAll) break;
      await _tts.speak(l.word);
      if (!_playingAll) break;
      await _tts.speak(l.sentence);
    }
    if (mounted) setState(() => _playingAll = false);
  }

  @override
  Widget build(BuildContext context) {
    final letters = kurmanjiAlphabet;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(tr(context, 'title.alphabet')),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _HeaderProgress(total: letters.length),
            const SizedBox(height: 16),
            _AudioBanner(onPlayAll: _playAll, playing: _playingAll),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: letters.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                // Make tiles a bit taller to avoid content overflow
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, i) {
                final l = letters[i];
                return _AlphabetTile(
                  letter: l,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => LetterDetailScreen(letter: l),
                    ),
                  ),
                  onPlay: () async {
                    await _tts.speak('${l.upper}${l.lower}');
                    await _tts.speak(l.word);
                    await _tts.speak(l.sentence);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderProgress extends StatelessWidget {
  const _HeaderProgress({this.total = 31});
  final int total;
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 22,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                tr(context, 'progress.title'),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '0/$total',
                style: const TextStyle(color: Colors.greenAccent),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: 0,
              minHeight: 8,
              backgroundColor: Colors.white24,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _stat('$total', tr(context, 'dash.letters'))),
              _divider(),
              Expanded(child: _stat('0', tr(context, 'progress.learned'))),
              _divider(),
              Expanded(child: _stat('0%', tr(context, 'progress.success'))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stat(String v, String l) => Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Text(v, style: const TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 4),
      Text(l, style: const TextStyle(color: Colors.white70)),
    ],
  );

  Widget _divider() => Container(width: 1, height: 28, color: Colors.white24);
}

class _AudioBanner extends StatelessWidget {
  const _AudioBanner({required this.onPlayAll, required this.playing});
  final VoidCallback onPlayAll;
  final bool playing;
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 20,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      child: Row(
        children: [
          const Icon(Icons.graphic_eq_rounded),
          const SizedBox(width: 8),
          Expanded(child: Text(tr(context, 'alphabet.audioTip'))),
          FilledButton.icon(
            onPressed: onPlayAll,
            icon: Icon(playing ? Icons.stop_rounded : Icons.play_arrow_rounded),
            label: Text(
              playing
                  ? tr(context, 'exam.finish')
                  : tr(context, 'alphabet.play_all'),
            ),
          ),
        ],
      ),
    );
  }
}

class _AlphabetTile extends StatelessWidget {
  const _AlphabetTile({required this.letter, this.onTap, this.onPlay});
  final KurmanjiLetter letter;
  final VoidCallback? onTap;
  final VoidCallback? onPlay;

  @override
  Widget build(BuildContext context) {
    final gradients = _tileGradients;
    final colors = gradients[letter.hashCode.abs() % gradients.length];
    return GlassCard(
      gradient: colors,
      // Slightly reduce padding to fit small grid tiles better
      padding: const EdgeInsets.all(12),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${letter.upper}${letter.lower}',
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                iconSize: 20,
                onPressed: onPlay,
                icon: const Icon(Icons.volume_up_rounded),
              ),
            ],
          ),
          const Spacer(),
          Text(
            letter.word.toLowerCase(),
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 8),
          Row(children: List.generate(4, (i) => _dot(i == 0))),
        ],
      ),
    );
  }

  Widget _dot(bool active) => Padding(
    padding: const EdgeInsets.only(left: 4.0),
    child: Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: active ? Colors.white : Colors.white54,
        borderRadius: BorderRadius.circular(3),
      ),
    ),
  );
}

const List<List<Color>> _tileGradients = [
  [Color(0xFF7E57C2), Color(0xFF6A1B9A)],
  [Color(0xFF26C6DA), Color(0xFF00ACC1)],
  [Color(0xFFFF5E8A), Color(0xFFF06292)],
  [Color(0xFF64B5F6), Color(0xFF1E88E5)],
  [Color(0xFFFFCA28), Color(0xFFFFA000)],
  [Color(0xFF81C784), Color(0xFF43A047)],
];
