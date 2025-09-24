import 'package:flutter/material.dart';
import 'package:newrozlearning/i18n/strings.dart';
import 'package:newrozlearning/screens/grammar_plan_screen.dart';
import 'package:newrozlearning/screens/alphabetical_vocab_screen.dart';
import 'package:newrozlearning/screens/subject_vocab_list_screen.dart';
import 'package:newrozlearning/screens/conversations_list_screen.dart';
import 'package:newrozlearning/screens/stories_list_screen.dart';
import 'package:newrozlearning/screens/exams_levels_screen.dart';
import 'package:newrozlearning/screens/books_screen.dart';
import 'package:newrozlearning/screens/kurdish_alphabet_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _Menu('menu.alphabet', Icons.abc_rounded, const KurdishAlphabetScreen()),
      _Menu('menu.grammar', Icons.rule_rounded, const GrammarPlanScreen()),
      _Menu(
        'menu.vocab',
        Icons.sort_by_alpha_rounded,
        const AlphabeticalVocabScreen(),
      ),
      _Menu(
        'menu.subjectVocab',
        Icons.sports_esports_rounded,
        const SubjectVocabListScreen(),
      ),
      _Menu(
        'menu.conversation',
        Icons.forum_rounded,
        const ConversationsListScreen(),
      ),
      _Menu(
        'menu.stories',
        Icons.auto_stories_rounded,
        const StoriesListScreen(),
      ),
      _Menu('menu.exams', Icons.quiz_rounded, const ExamsLevelsScreen()),
      _Menu('menu.books', Icons.menu_book_rounded, const BooksScreen()),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'title.categories'))),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.1,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) => _MenuTile(item: items[index]),
      ),
    );
  }
}

class _Menu {
  final String titleKey;
  final IconData icon;
  final Widget screen;
  const _Menu(this.titleKey, this.icon, this.screen);
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({required this.item});
  final _Menu item;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary.withOpacity(0.15);
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => item.screen)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item.icon, size: 36),
              const SizedBox(height: 12),
              Text(
                tr(context, item.titleKey),
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
