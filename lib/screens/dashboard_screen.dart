import 'package:flutter/material.dart';
import 'package:newrozlearning/theme/app_theme.dart';
import 'package:newrozlearning/screens/kurdish_alphabet_screen.dart';
import 'package:newrozlearning/screens/conversations_list_screen.dart';
import 'package:newrozlearning/screens/vocabulary_screen.dart';
import 'package:newrozlearning/widgets/dash_tile.dart';
import 'package:newrozlearning/i18n/strings.dart';
import 'package:newrozlearning/screens/stories_list_screen.dart';
import 'package:newrozlearning/screens/grammar_plan_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        child: Column(
          children: [
            _ProgressCard(),
            const SizedBox(height: 14),
            _bigTilesGrid(context),
          ],
        ),
      ),
    );
  }

  Widget _bigTilesGrid(BuildContext context) {
    // Home should focus on: Letters, Vocabulary, Grammar, Conversations, Stories
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.15,
      children: [
        // Letters
        DashTile(
          color: AppColors.orange,
          icon: Icons.abc_rounded,
          title: tr(context, 'dash.letters'),
          height: 170,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const KurdishAlphabetScreen()),
            );
          },
        ),
        // Vocabulary (Words)
        DashTile(
          color: AppColors.yellow,
          icon: Icons.translate_rounded,
          title: tr(context, 'dash.vocabulary'),
          height: 170,
          onTap: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const VocabularyScreen()));
          },
        ),
        // Grammar
        DashTile(
          color: AppColors.purple,
          icon: Icons.school_rounded,
          title: tr(context, 'dash.grammar'),
          height: 170,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const GrammarPlanScreen()),
            );
          },
        ),
        // Conversations
        DashTile(
          color: AppColors.dark,
          icon: Icons.forum_rounded,
          title: tr(context, 'title.conversation'),
          height: 170,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const ConversationsListScreen(),
              ),
            );
          },
        ),
        // Stories
        DashTile(
          color: AppColors.green,
          icon: Icons.auto_stories_rounded,
          title: tr(context, 'title.stories'),
          height: 170,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const StoriesListScreen()),
            );
          },
        ),
      ],
    );
  }
}

class _ProgressCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF7E57C2), Color(0xFF512DA8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.20),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.bar_chart_rounded, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                tr(context, 'progress.title'),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _metric('0', tr(context, 'progress.learned'))),
              _divider(),
              Expanded(child: _metric('75', tr(context, 'progress.total'))),
              _divider(),
              Expanded(child: _metric('0%', tr(context, 'progress.success'))),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _metric(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.white.withOpacity(0.9))),
      ],
    );
  }

  static Widget _divider() =>
      Container(width: 1, height: 28, color: Colors.white24);
}
