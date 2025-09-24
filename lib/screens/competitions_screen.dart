import 'package:flutter/material.dart';
import 'package:newrozlearning/services/game_session.dart';
import 'package:newrozlearning/theme/app_theme.dart';
import 'package:newrozlearning/widgets/gamified_header.dart';
import 'package:newrozlearning/i18n/strings.dart';

class CompetitionsScreen extends StatelessWidget {
  const CompetitionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = GameSessionScope.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
          children: [
            GamifiedHeader(title: tr(context, 'competitions.title')),
            _heroBanner(context, theme),
            const SizedBox(height: 20),
            Text(
              tr(context, 'competitions.friends'),
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            ...session.friendLeagueTasks.map((task) => _taskCard(theme, task)),
            const SizedBox(height: 28),
            _leaderboardCard(context, theme, session),
            const SizedBox(height: 28),
            _upcomingCard(context, theme),
          ],
        ),
      ),
    );
  }

  Widget _heroBanner(BuildContext context, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF6E4FFF), Color(0xFF5A3BE8)],
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 48),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr(context, 'competitions.heroTitle'),
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  tr(context, 'competitions.heroSubtitle'),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _taskCard(ThemeData theme, CompetitionTask task) {
    final progress = task.total == 0
        ? 1.0
        : (task.progress / task.total).clamp(0.0, 1.0);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
        color: Colors.white.withOpacity(0.04),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.white.withOpacity(0.1),
                foregroundColor: Colors.amberAccent,
                child: Icon(task.icon),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(task.title, style: theme.textTheme.titleMedium),
              ),
              if (task.timeLabel != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    task.timeLabel!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 12,
              color: AppColors.duoGreen,
              backgroundColor: Colors.white12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _leaderboardCard(
    BuildContext context,
    ThemeData theme,
    GameSession session,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border),
        color: Colors.white.withOpacity(0.04),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tr(context, 'competitions.leaderboardTitle'),
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          _leaderboardRow(rank: 1, name: 'Lîla ⚡️', color: Colors.amberAccent),
          _leaderboardRow(
            rank: 2,
            name: 'Tu',
            color: Colors.white,
            highlight: true,
          ),
          _leaderboardRow(
            rank: 3,
            name: 'Rezan 😎',
            color: const Color(0xFFD7A86E),
          ),
          const SizedBox(height: 20),
          Text(
            tr(
              context,
              'competitions.leaderboardHint',
            ).replaceFirst('{count}', '${session.leagueGoalLessons}'),
            style: theme.textTheme.bodyLarge?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () {},
            child: Text(tr(context, 'competitions.nextBattles')),
          ),
        ],
      ),
    );
  }

  Widget _leaderboardRow({
    required int rank,
    required String name,
    Color? color,
    bool highlight = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: highlight ? Colors.white.withOpacity(0.08) : Colors.transparent,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor:
                color?.withOpacity(0.2) ?? Colors.white.withOpacity(0.12),
            foregroundColor: color ?? Colors.white,
            child: Text(
              '$rank',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const Icon(Icons.chevron_left_rounded),
        ],
      ),
    );
  }

  Widget _upcomingCard(BuildContext context, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF1C2538), Color(0xFF161E2C)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tr(context, 'competitions.upcomingTitle'),
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Text(tr(context, 'competitions.upcomingSubtitle')),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            child: Text(tr(context, 'competitions.startNextLesson')),
          ),
        ],
      ),
    );
  }
}
