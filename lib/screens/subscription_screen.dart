import 'package:flutter/material.dart';
import 'package:newrozlearning/screens/categories_screen.dart';
import 'package:newrozlearning/theme/app_theme.dart';
import 'package:newrozlearning/widgets/gamified_header.dart';
import 'package:newrozlearning/i18n/strings.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
          children: [
            GamifiedHeader(title: tr(context, 'subscription.title')),
            Container(
              padding: const EdgeInsets.all(26),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: const LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [Color(0xFF1B2A48), Color(0xFF18223C)],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(
                        Icons.workspace_premium_rounded,
                        color: Colors.white,
                        size: 40,
                      ),
                      SizedBox(width: 12),
                      Text(
                        'SUPER',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    tr(context, 'subscription.superBenefits'),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 18),
                  _planCard(
                    context,
                    theme,
                    title: tr(context, 'subscription.plan.super'),
                    description: tr(context, 'subscription.plan.superDesc'),
                    price: tr(context, 'subscription.plan.superPrice'),
                    gradient: const [Color(0xFF5F3BE8), Color(0xFF482BB9)],
                  ),
                  const SizedBox(height: 18),
                  _planCard(
                    context,
                    theme,
                    title: tr(context, 'subscription.plan.family'),
                    description: tr(context, 'subscription.plan.familyDesc'),
                    price: tr(context, 'subscription.plan.superPrice'),
                    gradient: const [Color(0xFF4AB8FF), Color(0xFF1F83FF)],
                  ),
                  const SizedBox(height: 18),
                  _planCard(
                    context,
                    theme,
                    title: tr(context, 'subscription.plan.custom'),
                    description: tr(context, 'subscription.plan.customDesc'),
                    price: tr(context, 'subscription.plan.customPrice'),
                    gradient: const [Color(0xFFFF8C32), Color(0xFFFF5E62)],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: AppColors.border),
                color: Colors.white.withOpacity(0.04),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr(context, 'subscription.libraryTitle'),
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    tr(context, 'subscription.librarySubtitle'),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const CategoriesScreen(),
                      ),
                    ),
                    icon: const Icon(Icons.menu_book_rounded),
                    label: Text(tr(context, 'subscription.libraryButton')),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _planCard(
    BuildContext context,
    ThemeData theme, {
    required String title,
    required String description,
    required String price,
    required List<Color> gradient,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: gradient,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: theme.textTheme.bodyLarge?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 16),
          Text(
            price,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white, width: 1.6),
              backgroundColor: Colors.white.withOpacity(0.12),
            ),
            onPressed: () {},
            child: Text(tr(context, 'subscription.plan.cta')),
          ),
        ],
      ),
    );
  }
}
