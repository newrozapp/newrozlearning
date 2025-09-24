import 'package:flutter/material.dart';
import 'package:newrozlearning/services/game_session.dart';
import 'package:newrozlearning/theme/app_theme.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final PageController _controller = PageController();
  final TextEditingController _firstName = TextEditingController();
  final TextEditingController _lastName = TextEditingController();
  final TextEditingController _age = TextEditingController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    _firstName.dispose();
    _lastName.dispose();
    _age.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = GameSessionScope.of(context);
    final steps = 3;
    final progress = (_index + 1) / steps;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Profîla xwe çêke'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 10,
                  backgroundColor: Colors.white12,
                  color: AppColors.duoGreen,
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: PageView(
                  controller: _controller,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (value) => setState(() => _index = value),
                  children: [_nameStep(), _ageStep(), _goalStep(session)],
                ),
              ),
              Row(
                children: [
                  if (_index > 0)
                    OutlinedButton(
                      onPressed: () => _goTo(_index - 1),
                      child: const Text('Vegere'),
                    ),
                  const Spacer(),
                  FilledButton(
                    onPressed: () {
                      if (_index < steps - 1) {
                        _goTo(_index + 1);
                      } else {
                        Navigator.of(context).pop();
                      }
                    },
                    child: Text(
                      _index == steps - 1 ? 'Ez ewê bidomînim' : 'Pêşve',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _nameStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Navê te çi ye?',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 18),
        TextField(
          controller: _firstName,
          decoration: const InputDecoration(labelText: 'Nav'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _lastName,
          decoration: const InputDecoration(labelText: 'Navê malbatê'),
        ),
        const Spacer(),
        Text(
          'Tu dikarî vê agahiyê paşê li mîhengê biguherînî.',
          style: TextStyle(color: Colors.white.withOpacity(0.6)),
        ),
      ],
    );
  }

  Widget _ageStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Te çend salî ye?',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 24),
        TextField(
          controller: _age,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Temen'),
        ),
        const Spacer(),
        Text(
          'Bi têketina te li Newrozê tu şert û siyaseta nepenîtiyê qebûl dikî.',
          style: TextStyle(color: Colors.white.withOpacity(0.6)),
        ),
      ],
    );
  }

  Widget _goalStep(GameSession session) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Armanca te ya rojane di fêrkirinê de çi ye?',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 18),
        Expanded(
          child: ListView.builder(
            itemCount: session.dailyGoals.length,
            itemBuilder: (context, index) {
              final goal = session.dailyGoals[index];
              final selected = session.selectedGoalId == goal.id;
              return GestureDetector(
                onTap: () => setState(() => session.selectGoal(goal.id)),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: selected ? AppColors.duoGreen : AppColors.border,
                      width: selected ? 2 : 1,
                    ),
                    color: selected
                        ? AppColors.duoGreen.withOpacity(0.18)
                        : Colors.white.withOpacity(0.03),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              goal.subtitle,
                              style: const TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              goal.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (selected)
                        const Icon(
                          Icons.check_circle,
                          color: AppColors.duoGreen,
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void _goTo(int index) {
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
}
