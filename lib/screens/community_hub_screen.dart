import 'package:flutter/material.dart';
import 'package:newrozlearning/screens/profile_setup_screen.dart';
import 'package:newrozlearning/screens/streak_screen.dart';
import 'package:newrozlearning/services/game_session.dart';
import 'package:newrozlearning/theme/app_theme.dart';
import 'package:newrozlearning/widgets/gamified_header.dart';
import 'package:newrozlearning/i18n/strings.dart';

class CommunityHubScreen extends StatelessWidget {
  const CommunityHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final session = GameSessionScope.of(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
          children: [
            GamifiedHeader(title: tr(context, 'community.title')),
            _illustrationCard(context, theme),
            const SizedBox(height: 20),
            _menuItem(
              context,
              icon: Icons.person_pin_rounded,
              color: AppColors.duoBlue,
              title: tr(context, 'community.profile.title'),
              subtitle: tr(context, 'community.profile.subtitle'),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ProfileSetupScreen()),
              ),
            ),
            _menuItem(
              context,
              icon: Icons.video_call_rounded,
              color: AppColors.duoPurple,
              title: tr(context, 'community.calls.title'),
              subtitle: tr(context, 'community.calls.subtitle'),
              onTap: () =>
                  _showToast(context, tr(context, 'community.calls.soon')),
            ),
            _menuItem(
              context,
              icon: Icons.fitness_center_rounded,
              color: AppColors.duoOrange,
              title: tr(context, 'community.training.title'),
              subtitle: tr(context, 'community.training.subtitle'),
              onTap: () => Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const StreakScreen())),
            ),
            const SizedBox(height: 24),
            Text(
              tr(context, 'community.friendsHeading'),
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            ...session.friendSuggestions.map(
              (friend) => _friendCard(context, theme, friend),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () =>
                  _showToast(context, tr(context, 'community.addFriendsToast')),
              icon: const Icon(Icons.person_add_alt_rounded),
              label: Text(tr(context, 'community.addFriends')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _illustrationCard(BuildContext context, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF1E2740), Color(0xFF1B243A)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tr(context, 'community.hero.title'),
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            tr(context, 'community.hero.subtitle'),
            style: theme.textTheme.bodyLarge?.copyWith(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(
    BuildContext context, {
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
        color: Colors.white.withOpacity(0.04),
      ),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.25),
          foregroundColor: color,
          child: Icon(icon),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_left_rounded),
      ),
    );
  }

  Widget _friendCard(
    BuildContext context,
    ThemeData theme,
    FriendSuggestion friend,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
        color: Colors.white.withOpacity(0.03),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.duoBlue.withOpacity(0.2),
            child: Text(friend.emoji, style: const TextStyle(fontSize: 22)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(friend.name, style: theme.textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(
                  friend.subtitle,
                  style: TextStyle(color: Colors.white.withOpacity(0.6)),
                ),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: () {},
            child: Text(tr(context, 'community.follow')),
          ),
        ],
      ),
    );
  }

  void _showToast(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.black87,
      ),
    );
  }
}
