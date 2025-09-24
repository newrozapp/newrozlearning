import 'package:flutter/material.dart';
import 'package:newrozlearning/services/game_session.dart';
import 'package:newrozlearning/theme/app_theme.dart';
import 'package:newrozlearning/widgets/gamified_header.dart';
import 'package:newrozlearning/i18n/strings.dart';

class EnergyScreen extends StatelessWidget {
  const EnergyScreen({super.key});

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
            GamifiedHeader(title: tr(context, 'energy.title')),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: AppColors.border),
                gradient: const LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [Color(0xFFE35AB5), Color(0xFFDC3E9F)],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.favorite_rounded,
                            color: Colors.white,
                            size: 32,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            '${session.hearts}',
                            style: theme.textTheme.headlineMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        tr(context, 'stat.energy'),
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: LinearProgressIndicator(
                      value: session.hearts / session.maxHearts,
                      minHeight: 20,
                      backgroundColor: Colors.white.withOpacity(0.2),
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${session.hearts} / ${session.maxHearts}',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: Colors.white.withOpacity(0.18),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.autorenew_rounded,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(tr(context, 'energy.restoreHint')),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 26),
            Text(
              tr(context, 'energy.chargingOptions'),
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            _optionCard(
              theme,
              icon: Icons.flash_on_rounded,
              color: Colors.pinkAccent,
              title: tr(context, 'energy.recharge'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text('25'),
                  ),
                  const SizedBox(width: 10),
                  const Text('500'),
                  const SizedBox(width: 4),
                  const Icon(Icons.diamond_rounded),
                ],
              ),
            ),
            _optionCard(
              theme,
              icon: Icons.videocam_rounded,
              color: AppColors.duoBlue,
              title: tr(context, 'energy.watchAd'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(tr(context, 'energy.rewardEnergy')),
                  const SizedBox(width: 8),
                  const Icon(Icons.play_circle_fill_rounded),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _plusSection(context, theme),
          ],
        ),
      ),
    );
  }

  Widget _optionCard(
    ThemeData theme, {
    required IconData icon,
    required Color color,
    required String title,
    required Widget trailing,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
        color: Colors.white.withOpacity(0.03),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.2),
            foregroundColor: color,
            child: Icon(icon),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: theme.textTheme.titleMedium)),
          trailing,
        ],
      ),
    );
  }

  Widget _plusSection(BuildContext context, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF6A42F4), Color(0xFF5B38D8)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('SUPER', style: theme.textTheme.headlineSmall),
          const SizedBox(height: 10),
          Text(
            tr(context, 'energy.superSubtitle'),
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            child: Text(tr(context, 'energy.tryNow')),
          ),
        ],
      ),
    );
  }
}
