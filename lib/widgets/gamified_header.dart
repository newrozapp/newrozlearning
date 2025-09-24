import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:newrozlearning/services/game_session.dart';
import 'package:newrozlearning/theme/app_theme.dart';
import 'package:newrozlearning/i18n/strings.dart';

class GamifiedHeader extends StatelessWidget {
  const GamifiedHeader({super.key, this.title});

  final String? title;

  @override
  Widget build(BuildContext context) {
    final session = GameSessionScope.maybeOf(context) ?? GameSession();
    final now = DateFormat.Hm().format(DateTime.now());
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              now,
              style: theme.textTheme.titleMedium?.copyWith(
                color: Colors.white70,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title ?? '',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(
              width: 48,
              child: Navigator.of(context).canPop()
                  ? IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(
                        Icons.close_rounded,
                        color: Colors.white54,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.03),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _StatPill(
                icon: Icons.bolt_rounded,
                label: tr(context, 'stat.energy'),
                value: '${session.hearts}',
              ),
              _StatPill(
                icon: Icons.local_fire_department_rounded,
                label: tr(context, 'stat.streak'),
                value: '${session.streakDays}',
              ),
              _StatPill(
                icon: Icons.diamond_rounded,
                label: tr(context, 'stat.gems'),
                value: '${session.gems}',
              ),
              _StatPill(
                icon: Icons.flag_circle_rounded,
                label: tr(context, 'stat.language'),
                value: session.language,
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
      ],
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(width: 4),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12),
        ),
      ],
    );
  }
}
