import 'package:flutter/material.dart';
import 'package:newrozlearning/services/game_session.dart';
import 'package:newrozlearning/theme/app_theme.dart';

class LessonPracticeScreen extends StatefulWidget {
  const LessonPracticeScreen({super.key});

  @override
  State<LessonPracticeScreen> createState() => _LessonPracticeScreenState();
}

class _LessonPracticeScreenState extends State<LessonPracticeScreen> {
  final List<String> _options = [
    'Çay',
    'Şekir',
    'Slav',
    'Bi xatirê te',
    'Qehwê',
    'Dayik',
    'Ji kerema xwe',
  ];
  final List<String> _solution = ['Slav', 'Çay', 'Dayik', 'Qehwê'];
  final List<String> _selected = [];
  bool _checked = false;
  bool _correct = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final session = GameSessionScope.of(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Dersa nû'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: LinearProgressIndicator(
                  value: 0.45,
                  minHeight: 10,
                  backgroundColor: Colors.white10,
                  color: AppColors.duoGreen,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 48),
                  Text(
                    'Xeletê berê',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.orangeAccent,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.border),
                  color: Colors.white.withOpacity(0.04),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ev hevokê wergerîne',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.volume_up_rounded),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              color: Colors.white.withOpacity(0.06),
                            ),
                            child: const Text(
                              'Hallo, Tee oder Kaffee?',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: _selected
                          .map(
                            (word) => Chip(
                              backgroundColor: Colors.white.withOpacity(0.12),
                              label: Text(
                                word,
                                style: const TextStyle(fontSize: 18),
                              ),
                              deleteIcon: const Icon(Icons.close_rounded),
                              onDeleted: () => _removeWord(word),
                            ),
                          )
                          .toList(),
                    ),
                    if (_checked)
                      Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: Text(
                          _correct
                              ? 'Afirîn! Bersiva te rast bû.'
                              : 'Dîsa biceribîne. Divê were: Slav Çay Dayik Qehwê.',
                          style: TextStyle(
                            color: _correct
                                ? Colors.lightGreenAccent
                                : Colors.redAccent,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const Spacer(),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: _options
                    .map(
                      (word) => GestureDetector(
                        onTap: () => _toggleWord(word),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: _selected.contains(word)
                                  ? AppColors.duoGreen
                                  : AppColors.border,
                            ),
                            color: _selected.contains(word)
                                ? AppColors.duoGreen.withOpacity(0.25)
                                : Colors.white.withOpacity(0.03),
                          ),
                          child: Text(word, style: theme.textTheme.titleMedium),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _selected.isEmpty
                    ? null
                    : () {
                        setState(() {
                          _checked = true;
                          _correct = _selected.join(' ') == _solution.join(' ');
                          if (_correct) {
                            session.xp += 10;
                          } else {
                            session.consumeHeart();
                          }
                        });
                      },
                child: const Text('Kontrol bike'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _toggleWord(String word) {
    setState(() {
      _checked = false;
      if (_selected.contains(word)) {
        _selected.remove(word);
      } else {
        _selected.add(word);
      }
    });
  }

  void _removeWord(String word) {
    setState(() {
      _checked = false;
      _selected.remove(word);
    });
  }
}
