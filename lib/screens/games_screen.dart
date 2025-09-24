import 'package:flutter/material.dart';
import 'package:newrozlearning/widgets/glass_card.dart';
import 'package:newrozlearning/i18n/strings.dart';

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text(tr(context, 'nav.games', fallback: 'Games'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        children: const [
          _GameCard(
            icon: Icons.quiz_rounded,
            title: 'Quiz — Letters',
            subtitle: 'Test alphabet recognition',
          ),
          SizedBox(height: 12),
          _GameCard(
            icon: Icons.compare_arrows_rounded,
            title: 'Match — Vocabulary',
            subtitle: 'Match words with meanings',
          ),
          SizedBox(height: 12),
          _GameCard(
            icon: Icons.graphic_eq_rounded,
            title: 'Listening — Phrases',
            subtitle: 'Listen and choose the phrase',
          ),
        ],
      ),
    );
  }
}

class _GameCard extends StatelessWidget {
  const _GameCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: () {},
      child: Row(
        children: [
          Icon(icon),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const Icon(Icons.chevron_left),
        ],
      ),
    );
  }
}
