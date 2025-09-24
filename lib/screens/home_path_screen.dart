import 'package:flutter/material.dart';
import 'package:newrozlearning/screens/categories_screen.dart';
import 'package:newrozlearning/screens/community_hub_screen.dart';
import 'package:newrozlearning/screens/lesson_practice_screen.dart';
import 'package:newrozlearning/screens/settings_screen.dart';
import 'package:newrozlearning/screens/store_screen.dart';
import 'package:newrozlearning/screens/streak_screen.dart';
import 'package:newrozlearning/screens/subject_vocab_list_screen.dart';
import 'package:newrozlearning/services/game_session.dart';
import 'package:newrozlearning/theme/app_theme.dart';
import 'package:newrozlearning/widgets/gamified_header.dart';
import 'package:newrozlearning/i18n/strings.dart';

class HomePathScreen extends StatelessWidget {
  const HomePathScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final session = GameSessionScope.of(context);
    final stages = session.stages;
    final activeStage = session.activeStage;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
          children: [
            const GamifiedHeader(title: 'Rêya fêrkirinê'),
            _statsBar(context, session, theme),
            const SizedBox(height: 18),
            _StagePath(
              stages: stages,
              activeStageId: activeStage.id,
              onStageTap: (stage) {
                if (!stage.unlocked) return;
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const LessonPracticeScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const SubjectVocabListScreen(),
                      ),
                    ),
                    icon: const Icon(Icons.menu_book_rounded),
                    label: Text(tr(context, 'home.subjectVocab')),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const LessonPracticeScreen(),
                      ),
                    ),
                    icon: const Icon(Icons.auto_stories_rounded),
                    label: Text(tr(context, 'home.quickLesson')),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            _dailyChest(context, session, theme),
            const SizedBox(height: 24),
            Text(
              tr(context, 'home.keepMotivation'),
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            _streakCard(context, session, theme),
            const SizedBox(height: 24),
            Text(
              tr(context, 'home.dailyChallengeReminder'),
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            _challengeBanner(context, session, theme),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: _QuickActionsBar(),
        ),
      ),
    );
  }

  Widget _statsBar(BuildContext context, GameSession session, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF1E2A3C), Color(0xFF172033)],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _statChip(
            Icons.favorite_rounded,
            '${session.hearts}',
            tr(context, 'stat.energy'),
            Colors.pinkAccent,
          ),
          _statChip(
            Icons.diamond_rounded,
            '${session.gems}',
            tr(context, 'stat.gems'),
            AppColors.duoBlue,
          ),
          _statChip(
            Icons.local_fire_department_rounded,
            '${session.streakDays}',
            tr(context, 'stat.streak'),
            AppColors.duoOrange,
          ),
          _statChip(
            Icons.flag_circle_rounded,
            session.language,
            tr(context, 'stat.language'),
            AppColors.duoGreen,
          ),
        ],
      ),
    );
  }

  Widget _statChip(IconData icon, String value, String label, Color color) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          foregroundColor: color,
          child: Icon(icon),
        ),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(
          label,
          style: const TextStyle(color: Colors.white60, fontSize: 12),
        ),
      ],
    );
  }

  Widget _dailyChest(
    BuildContext context,
    GameSession session,
    ThemeData theme,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border),
        color: Colors.white.withOpacity(0.04),
      ),
      child: Row(
        children: [
          Container(
            width: 74,
            height: 74,
            decoration: BoxDecoration(
              color: const Color(0xFF53341D),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Icon(
              Icons.lock_rounded,
              color: Colors.amberAccent,
              size: 36,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr(context, 'home.dailyContest'),
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  tr(
                    context,
                    'home.dailyChestHint',
                  ).replaceFirst('{count}', '${session.leagueGoalLessons}'),
                  style: TextStyle(color: Colors.white.withOpacity(0.6)),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value:
                      session.completedLessonsToday / session.leagueGoalLessons,
                  backgroundColor: Colors.white12,
                  color: AppColors.duoGreen,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _streakCard(
    BuildContext context,
    GameSession session,
    ThemeData theme,
  ) {
    return GestureDetector(
      onTap: () => Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const StreakScreen())),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          gradient: const LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Color(0xFFFFB347), Color(0xFFFF8C32)],
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.local_fire_department_rounded,
              color: Colors.white,
              size: 48,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr(
                      context,
                      'home.streakTitle',
                    ).replaceFirst('{days}', '${session.streakDays}'),
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    tr(context, 'home.streakSubtitle'),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _challengeBanner(
    BuildContext context,
    GameSession session,
    ThemeData theme,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border),
        color: Colors.white.withOpacity(0.03),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(session.dailyChallengeLabel, style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: LinearProgressIndicator(
              value:
                  (session.dailyChallengeProgress / session.dailyChallengeTotal)
                      .clamp(0.0, 1.0),
              minHeight: 14,
              backgroundColor: Colors.white12,
              color: AppColors.duoGreen,
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed:
                session.dailyChallengeProgress >= session.dailyChallengeTotal
                ? null
                : () => session.completeDailyChallenge(),
            child: Text(tr(context, 'home.challengeCta')),
          ),
        ],
      ),
    );
  }
}

class _QuickActionsBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
        color: Colors.white.withOpacity(0.05),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _QuickActionButton(
            icon: Icons.apps_rounded,
            label: tr(context, 'nav.categories'),
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const CategoriesScreen())),
          ),
          _QuickActionButton(
            icon: Icons.groups_rounded,
            label: tr(context, 'nav.community'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const CommunityHubScreen()),
            ),
          ),
          _QuickActionButton(
            icon: Icons.storefront_rounded,
            label: tr(context, 'nav.store'),
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const StoreScreen())),
          ),
          _QuickActionButton(
            icon: Icons.settings_rounded,
            label: tr(context, 'nav.settings'),
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const SettingsScreen())),
          ),
        ],
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.08),
            ),
            child: Icon(icon, size: 22),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _StagePath extends StatelessWidget {
  const _StagePath({
    required this.stages,
    required this.activeStageId,
    this.onStageTap,
  });

  final List<LearningStageState> stages;
  final String activeStageId;
  final ValueChanged<LearningStageState>? onStageTap;

  @override
  Widget build(BuildContext context) {
    const axisWidth = 96.0;
    return Column(
      children: [
        for (var i = 0; i < stages.length; i++) ...[
          _StageNode(
            stage: stages[i],
            alignLeft: i.isEven,
            axisWidth: axisWidth,
            isCurrent: stages[i].id == activeStageId,
            onTap: stages[i].unlocked
                ? () => onStageTap?.call(stages[i])
                : null,
          ),
          if (i < stages.length - 1)
            _StageConnector(
              axisWidth: axisWidth,
              unlocked: stages[i + 1].unlocked,
            ),
        ],
      ],
    );
  }
}

class _StageNode extends StatelessWidget {
  const _StageNode({
    required this.stage,
    required this.alignLeft,
    required this.axisWidth,
    required this.isCurrent,
    this.onTap,
  });

  final LearningStageState stage;
  final bool alignLeft;
  final double axisWidth;
  final bool isCurrent;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    const placeholder = SizedBox(height: 120);
    final info = _StageInfo(stage: stage, alignEnd: alignLeft);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: alignLeft ? info : placeholder),
          SizedBox(
            width: axisWidth,
            child: _StageBubble(
              stage: stage,
              isCurrent: isCurrent,
              onTap: onTap,
            ),
          ),
          Expanded(child: alignLeft ? placeholder : info),
        ],
      ),
    );
  }
}

class _StageBubble extends StatelessWidget {
  const _StageBubble({
    required this.stage,
    required this.isCurrent,
    this.onTap,
  });

  final LearningStageState stage;
  final bool isCurrent;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final locked = !stage.unlocked;
    final colors = locked
        ? [Colors.blueGrey.shade800, Colors.blueGrey.shade700]
        : [stage.color.withOpacity(0.95), stage.color];

    return Center(
      child: GestureDetector(
        onTap: locked ? null : onTap,
        child: SizedBox(
          width: 92,
          height: 92,
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 320),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: colors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: isCurrent
                      ? Border.all(color: Colors.white, width: 4)
                      : stage.isCompleted
                      ? Border.all(color: Colors.white70, width: 2)
                      : null,
                  boxShadow: locked
                      ? null
                      : [
                          BoxShadow(
                            color: stage.color.withOpacity(0.45),
                            blurRadius: 18,
                            offset: const Offset(0, 12),
                          ),
                        ],
                ),
              ),
              Icon(
                stage.icon,
                color: locked ? Colors.white54 : Colors.white,
                size: 34,
              ),
              if (stage.isBoss)
                Positioned(
                  top: 12,
                  right: 14,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.flag_rounded,
                      size: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              if (locked)
                const Positioned(
                  bottom: 16,
                  child: Icon(
                    Icons.lock_rounded,
                    color: Colors.white70,
                    size: 18,
                  ),
                )
              else if (stage.isCompleted)
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(4),
                    child: const Icon(
                      Icons.check_rounded,
                      size: 16,
                      color: Colors.green,
                    ),
                  ),
                )
              else
                Positioned(
                  bottom: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.35),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      '${stage.completedLessons}/${stage.totalLessons}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StageInfo extends StatelessWidget {
  const _StageInfo({required this.stage, required this.alignEnd});

  final LearningStageState stage;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Align(
      alignment: alignEnd ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 220),
        child: Column(
          crossAxisAlignment: alignEnd
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Text(
              stage.title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
              textAlign: alignEnd ? TextAlign.end : TextAlign.start,
            ),
            if (stage.summary.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                stage.summary,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.white70,
                  height: 1.4,
                ),
                textAlign: alignEnd ? TextAlign.end : TextAlign.start,
              ),
            ],
            if (stage.focusSkills.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                alignment: alignEnd ? WrapAlignment.end : WrapAlignment.start,
                spacing: 6,
                runSpacing: 6,
                children: stage.focusSkills
                    .take(3)
                    .map((skill) => _SkillChip(label: skill))
                    .toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  const _SkillChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white24),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white70, fontSize: 11),
      ),
    );
  }
}

class _StageConnector extends StatelessWidget {
  const _StageConnector({required this.axisWidth, required this.unlocked});

  final double axisWidth;
  final bool unlocked;

  @override
  Widget build(BuildContext context) {
    final color = unlocked ? Colors.white30 : Colors.white12;
    return SizedBox(
      height: 64,
      child: Row(
        children: [
          const Expanded(child: SizedBox()),
          SizedBox(
            width: axisWidth,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(
                5,
                (_) => Container(
                  width: 7,
                  height: 10,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
          ),
          const Expanded(child: SizedBox()),
        ],
      ),
    );
  }
}
