import 'package:flutter/material.dart';
import 'package:newrozlearning/services/game_session.dart';
import 'package:newrozlearning/theme/app_theme.dart';
import 'package:newrozlearning/widgets/gamified_header.dart';
import 'package:newrozlearning/i18n/strings.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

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
            GamifiedHeader(title: tr(context, 'nav.store')),
            _walletCard(session, theme),
            const SizedBox(height: 24),
            Text('Tiştên min', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            SizedBox(
              height: 160,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: session.inventory.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  final item = session.inventory[index];
                  return _inventoryCard(theme, item);
                },
              ),
            ),
            const SizedBox(height: 32),
            Text('Pêşnîyarên taybet', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            ...session.specialOffers.map(
              (offer) => _offerTile(context, theme, offer),
            ),
          ],
        ),
      ),
    );
  }

  Widget _walletCard(GameSession session, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.border),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF152032), Color(0xFF111A2A)],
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
                    Icons.diamond_rounded,
                    color: Colors.cyanAccent,
                    size: 28,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${session.gems}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 26,
                    ),
                  ),
                ],
              ),
              Text(
                'Zîv',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.white70,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Zîvên xwe bi tiştên ku rişt û pêşveçûnê te alîkar dikin biguherîne.',
            style: theme.textTheme.bodyLarge?.copyWith(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _inventoryCard(ThemeData theme, PlayerInventoryItem item) {
    return Container(
      width: 180,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
        color: Colors.white.withOpacity(0.04),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: (item.color ?? AppColors.duoGreen).withOpacity(
              0.2,
            ),
            foregroundColor: item.color ?? AppColors.duoGreen,
            child: Icon(item.icon, size: 30),
          ),
          const SizedBox(height: 12),
          Text(item.title, style: theme.textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(
            item.subtitle,
            style: TextStyle(color: Colors.white.withOpacity(0.6)),
          ),
        ],
      ),
    );
  }

  Widget _offerTile(BuildContext context, ThemeData theme, StoreOffer offer) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
        color: Colors.white.withOpacity(0.04),
      ),
      child: Row(
        children: [
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              color: offer.accent.withOpacity(0.2),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(offer.icon, color: offer.accent, size: 34),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: offer.accent.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        offer.badge,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(offer.title, style: theme.textTheme.titleMedium),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  offer.description,
                  style: TextStyle(color: Colors.white.withOpacity(0.6)),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () => _showToast(context, offer.cta),
            child: Text(offer.cta),
          ),
        ],
      ),
    );
  }

  void _showToast(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }
}
