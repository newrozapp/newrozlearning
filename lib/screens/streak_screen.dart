import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:newrozlearning/services/game_session.dart';
import 'package:newrozlearning/theme/app_theme.dart';
import 'package:newrozlearning/widgets/gamified_header.dart';

class StreakScreen extends StatelessWidget {
  const StreakScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = GameSessionScope.of(context);
    final theme = Theme.of(context);
    final now = DateTime.now();
    final firstDayOfMonth = DateTime(now.year, now.month, 1);
    final totalDays = DateUtils.getDaysInMonth(now.year, now.month);
    final days = List.generate(
      totalDays,
      (index) => DateTime(now.year, now.month, index + 1),
    );
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
          children: [
            const GamifiedHeader(title: 'Riştê'),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: const LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [Color(0xFFFFA53C), Color(0xFFFF8927)],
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
                          '${session.streakDays} roj riştê!',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Bi fêrkirina rojane riştê xwe biparêze.',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                    ),
                    onPressed: () => session.incrementStreak(),
                    child: const Text('Parve bike'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              DateFormat('MMMM yyyy', 'en').format(now),
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: AppColors.border),
                color: Colors.white.withOpacity(0.04),
              ),
              child: Column(
                children: [
                  _calendarHeader(theme),
                  const SizedBox(height: 12),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 8,
                        ),
                    itemCount: firstDayOfMonth.weekday % 7 + days.length,
                    itemBuilder: (context, index) {
                      if (index < firstDayOfMonth.weekday % 7) {
                        return const SizedBox.shrink();
                      }
                      final day = days[index - firstDayOfMonth.weekday % 7];
                      final isToday = DateUtils.isSameDay(day, now);
                      final isComplete = day.day < now.day;
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: isComplete
                              ? Colors.amberAccent.withOpacity(0.25)
                              : Colors.white.withOpacity(0.05),
                          border: Border.all(
                            color: isToday ? Colors.white : Colors.white12,
                            width: isToday ? 2 : 1,
                          ),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${day.day}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              if (isToday)
                                const Icon(
                                  Icons.flag_circle_rounded,
                                  size: 16,
                                  color: Colors.white,
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _streakGoals(theme),
          ],
        ),
      ),
    );
  }

  Widget _calendarHeader(ThemeData theme) {
    const days = ['Y', 'D', 'S', 'Ç', 'P', 'Î', 'Ş'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: days
          .map(
            (day) => Expanded(
              child: Center(
                child: Text(
                  day,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.white54,
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _streakGoals(ThemeData theme) {
    final goals = const [
      {'label': '7 roj', 'reward': '35 zîv bistîne'},
      {'label': '14 roj', 'reward': '140 zîv bistîne'},
      {'label': '30 roj', 'reward': '210 zîv bistîne'},
      {'label': '50 roj', 'reward': '350 zîv bistîne'},
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Armanca riştê', style: theme.textTheme.titleLarge),
        const SizedBox(height: 12),
        ...goals.map(
          (goal) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppColors.border),
              color: Colors.white.withOpacity(0.04),
            ),
            child: Row(
              children: [
                Expanded(child: Text(goal['label']!)),
                Text(
                  goal['reward']!,
                  style: TextStyle(color: Colors.white.withOpacity(0.7)),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () {},
          child: const Text('Li armanca xwe bidomîne'),
        ),
      ],
    );
  }
}
