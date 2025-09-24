import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class PlayerInventoryItem {
  PlayerInventoryItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.count = 0,
    this.color,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color? color;
  int count;
}

class StoreOffer {
  StoreOffer({
    required this.id,
    required this.title,
    required this.description,
    required this.cta,
    required this.icon,
    required this.badge,
    required this.accent,
  });

  final String id;
  final String title;
  final String description;
  final String cta;
  final IconData icon;
  final String badge;
  final Color accent;
}

class DailyGoalOption {
  DailyGoalOption({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.minutes,
  });

  final String id;
  final String title;
  final String subtitle;
  final int minutes;
}

class CompetitionTask {
  CompetitionTask({
    required this.id,
    required this.title,
    required this.progress,
    required this.total,
    required this.icon,
    this.timeLabel,
  });

  final String id;
  final String title;
  final int progress;
  final int total;
  final IconData icon;
  final String? timeLabel;
}

class FriendSuggestion {
  FriendSuggestion({
    required this.name,
    required this.emoji,
    required this.subtitle,
  });

  final String name;
  final String emoji;
  final String subtitle;
}

enum UploadKind { book, story }

class UploadedItem {
  UploadedItem({
    required this.id,
    required this.name,
    required this.kind,
    required this.addedAt,
    this.path,
  });

  final String id;
  final String name;
  final UploadKind kind;
  final DateTime addedAt;
  final String? path;
}

class LearningStageState {
  LearningStageState({
    required this.id,
    required this.title,
    required this.summary,
    required this.focusSkills,
    required this.totalLessons,
    required this.completedLessons,
    required this.unlocked,
    required this.icon,
    Color? color,
    this.isBoss = false,
  }) : color = color ?? const Color(0xFF607D8B);

  final String id;
  final String title;
  final String summary;
  final List<String> focusSkills;
  final int totalLessons;
  int completedLessons;
  bool unlocked;
  final IconData icon;
  final Color color;
  final bool isBoss;

  double get progress =>
      totalLessons == 0 ? 0 : (completedLessons / totalLessons).clamp(0, 1);
  bool get isCompleted => completedLessons >= totalLessons;
}

class GameSession extends ChangeNotifier {
  GameSession();

  int hearts = 25;
  int maxHearts = 25;
  int gems = 500;
  int streakDays = 1;
  int xp = 123;
  int leagueRank = 2;
  int leagueGoalLessons = 9;
  int completedLessonsToday = 2;
  int energy = 25;
  int maxEnergy = 25;
  String language = 'Kurdî';
  String dailyChallengeLabel = 'Du dersên paşîn qediye';
  int dailyChallengeProgress = 2;
  int dailyChallengeTotal = 1;

  final List<UploadedItem> uploads = [];

  final List<LearningStageState> stages = [
    LearningStageState(
      id: 'basics',
      title: 'Bingehîn',
      summary: 'Frazeyên destpêkî û peyvên hêsan.',
      focusSkills: ['Alfabey', 'Silav'],
      totalLessons: 6,
      completedLessons: 6,
      unlocked: true,
      icon: Icons.menu_book_rounded,
      color: const Color(0xFFFFC04A),
    ),
    LearningStageState(
      id: 'numbers',
      title: 'Hejmar',
      summary: 'Hejmar û hesabên hêsan.',
      focusSkills: ['1-10', 'Pirs'],
      totalLessons: 5,
      completedLessons: 2,
      unlocked: true,
      icon: Icons.calculate_rounded,
      color: const Color(0xFFFFA726),
    ),
    LearningStageState(
      id: 'daily_words',
      title: 'Peyvên rojane',
      summary: 'Hevokên rojane ji bo axaftinê.',
      focusSkills: ['Gotin', 'Wêje'],
      totalLessons: 5,
      completedLessons: 0,
      unlocked: true,
      icon: Icons.chat_bubble_outline_rounded,
      color: const Color(0xFF66BB6A),
    ),
    LearningStageState(
      id: 'colors',
      title: 'Reng û şik',
      summary: 'Rengen, teşbîh û navên wan.',
      focusSkills: ['Reng', 'Navnîşandin'],
      totalLessons: 4,
      completedLessons: 0,
      unlocked: false,
      icon: Icons.palette_rounded,
      color: const Color(0xFFEF5350),
    ),
    LearningStageState(
      id: 'checkpoint_1',
      title: 'Checkpoint 1',
      summary: 'Ji bo şopandina bingehîn.',
      focusSkills: const [],
      totalLessons: 1,
      completedLessons: 0,
      unlocked: false,
      icon: Icons.shield_rounded,
      color: const Color(0xFF3949AB),
      isBoss: true,
    ),
    LearningStageState(
      id: 'daily_life',
      title: 'Jiyana rojane',
      summary: 'Çalakiyên malbat û xalên herêmî.',
      focusSkills: ['Xwarin', 'Rojane'],
      totalLessons: 6,
      completedLessons: 0,
      unlocked: false,
      icon: Icons.groups_rounded,
      color: const Color(0xFFFFB74D),
    ),
    LearningStageState(
      id: 'sentences',
      title: 'Hevokên bingehîn',
      summary: 'Çêkirina hevokên kurt û alîkar.',
      focusSkills: ['Hevok', 'Rêzim'],
      totalLessons: 5,
      completedLessons: 0,
      unlocked: false,
      icon: Icons.local_cafe_rounded,
      color: const Color(0xFFFFD54F),
    ),
    LearningStageState(
      id: 'checkpoint_2',
      title: 'Checkpoint 2',
      summary: 'Şopandina hevokan yên bingehîn.',
      focusSkills: const [],
      totalLessons: 1,
      completedLessons: 0,
      unlocked: false,
      icon: Icons.verified_rounded,
      color: const Color(0xFF3D5AFE),
      isBoss: true,
    ),
    LearningStageState(
      id: 'places',
      title: 'Cih û navnîşan',
      summary: 'Navên cih û rê da xwestin.',
      focusSkills: ['Navnîşan', 'Pirs'],
      totalLessons: 4,
      completedLessons: 0,
      unlocked: false,
      icon: Icons.place_rounded,
      color: const Color(0xFF4DD0E1),
    ),
    LearningStageState(
      id: 'directions',
      title: 'Rêberî',
      summary: 'Alîkarî ji bo rê danan û hûrguhandin.',
      focusSkills: ['Rê', 'Pirsîn'],
      totalLessons: 4,
      completedLessons: 0,
      unlocked: false,
      icon: Icons.navigation_rounded,
      color: const Color(0xFFFF7043),
    ),
    LearningStageState(
      id: 'grammar_core',
      title: 'Rêzimanê bingehîn',
      summary: 'Ferheng û pêkhatên gramera sereke.',
      focusSkills: ['Rêziman', 'Negasyon'],
      totalLessons: 5,
      completedLessons: 0,
      unlocked: false,
      icon: Icons.auto_awesome_rounded,
      color: const Color(0xFFAB47BC),
    ),
    LearningStageState(
      id: 'conversation',
      title: 'Hevpeyvîn',
      summary: 'Mijarên rojane û axaftina şexsî.',
      focusSkills: ['Hevpeyvîn', 'Bikaranîn'],
      totalLessons: 6,
      completedLessons: 0,
      unlocked: false,
      icon: Icons.forum_rounded,
      color: const Color(0xFF26A69A),
    ),
    LearningStageState(
      id: 'final_checkpoint',
      title: 'Tacı',
      summary: 'Şopandina dawî ya rêwîtî.',
      focusSkills: const [],
      totalLessons: 1,
      completedLessons: 0,
      unlocked: false,
      icon: Icons.emoji_events_rounded,
      color: const Color(0xFFFFCA28),
      isBoss: true,
    ),
  ];

  final List<PlayerInventoryItem> inventory = [
    PlayerInventoryItem(
      id: 'double_or_nothing',
      title: 'Xal ducarî',
      subtitle: 'x1',
      icon: Icons.casino,
      color: const Color(0xFF8B5CF6),
      count: 1,
    ),
    PlayerInventoryItem(
      id: 'time_boost',
      title: 'Dirêjkirina demê',
      subtitle: 'x1',
      icon: Icons.timer_rounded,
      color: const Color(0xFFFF8C32),
      count: 1,
    ),
    PlayerInventoryItem(
      id: 'freeze',
      title: 'Sardkirina riştê',
      subtitle: 'x2',
      icon: Icons.ac_unit_rounded,
      color: const Color(0xFF2EC2FF),
      count: 2,
    ),
  ];

  final List<StoreOffer> specialOffers = [
    StoreOffer(
      id: 'friends_chest',
      title: 'Qutiya hevalan',
      description: 'Nû',
      cta: 'Bistîne',
      icon: Icons.volunteer_activism_rounded,
      badge: 'Nû',
      accent: const Color(0xFFFF4F8B),
    ),
    StoreOffer(
      id: 'duo_tool',
      title: 'Xelata amûrê Newroz',
      description: 'Dest pê bike',
      cta: 'Dest pê bike',
      icon: Icons.emoji_emotions_rounded,
      badge: '123 zîv',
      accent: const Color(0xFF58CC02),
    ),
    StoreOffer(
      id: 'free_chest',
      title: 'Qutiya belaş',
      description: 'Reklam bibîne',
      cta: 'Reklam bibîne',
      icon: Icons.lock_rounded,
      badge: 'Belaş',
      accent: const Color(0xFF2EC2FF),
    ),
  ];

  final List<DailyGoalOption> dailyGoals = [
    DailyGoalOption(
      id: 'casual',
      title: '5 deqîqe / rojê',
      subtitle: 'Asayî',
      minutes: 5,
    ),
    DailyGoalOption(
      id: 'regular',
      title: '10 deqîqe / rojê',
      subtitle: 'Rêzkirî',
      minutes: 10,
    ),
    DailyGoalOption(
      id: 'serious',
      title: '15 deqîqe / rojê',
      subtitle: 'Ciddî',
      minutes: 15,
    ),
    DailyGoalOption(
      id: 'intense',
      title: '20 deqîqe / rojê',
      subtitle: 'Têkildar',
      minutes: 20,
    ),
  ];

  String? selectedGoalId = 'casual';

  final List<CompetitionTask> friendLeagueTasks = [
    CompetitionTask(
      id: 'friends_follow',
      title: 'Hevaleke yekem bişopîne',
      progress: 1,
      total: 0,
      icon: Icons.person_add_alt_rounded,
      timeLabel: '1r',
    ),
    CompetitionTask(
      id: 'daily_lessons',
      title: 'Du dersên paşîn biqedîne',
      progress: 2,
      total: 1,
      icon: Icons.auto_stories_rounded,
      timeLabel: '2s',
    ),
  ];

  final List<FriendSuggestion> friendSuggestions = [
    FriendSuggestion(name: 'Rojîn', emoji: '🎉', subtitle: 'Niha ders qediya!'),
    FriendSuggestion(
      name: 'Alan',
      emoji: '🔥',
      subtitle: '14 roj riştê dimeşîne',
    ),
    FriendSuggestion(
      name: 'Sefîn',
      emoji: '💡',
      subtitle: 'Dixwaze bi te re çelengê bike',
    ),
  ];

  LearningStageState get activeStage {
    return stages.firstWhere(
      (stage) => stage.unlocked && !stage.isCompleted,
      orElse: () => stages.first,
    );
  }

  void completeLessonOnStage(String stageId) {
    final stage = stages.firstWhere((element) => element.id == stageId);
    if (stage.completedLessons < stage.totalLessons) {
      stage.completedLessons += 1;
      if (stage.isCompleted) {
        _unlockNextStage(stageId);
      }
      notifyListeners();
    }
  }

  void _unlockNextStage(String stageId) {
    final index = stages.indexWhere((s) => s.id == stageId);
    if (index >= 0 && index + 1 < stages.length) {
      final next = stages[index + 1];
      if (!next.unlocked) {
        next.unlocked = true;
      }
    }
  }

  void spendGems(int amount) {
    if (gems >= amount) {
      gems -= amount;
      notifyListeners();
    }
  }

  void restoreHearts(int amount) {
    hearts = (hearts + amount).clamp(0, maxHearts);
    notifyListeners();
  }

  void consumeHeart() {
    if (hearts > 0) {
      hearts -= 1;
      notifyListeners();
    }
  }

  void selectGoal(String id) {
    if (selectedGoalId == id) return;
    selectedGoalId = id;
    notifyListeners();
  }

  void completeDailyChallenge() {
    if (dailyChallengeProgress < dailyChallengeTotal) {
      dailyChallengeProgress = dailyChallengeTotal;
      gems += 35;
      notifyListeners();
    }
  }

  void incrementStreak() {
    streakDays += 1;
    notifyListeners();
  }

  void addUpload(UploadedItem item) {
    uploads.insert(0, item);
    notifyListeners();
  }
}

class GameSessionScope extends InheritedNotifier<GameSession> {
  const GameSessionScope({
    super.key,
    required super.notifier,
    required super.child,
  });

  static final GameSession _fallback = GameSession();

  static GameSession? maybeOf(BuildContext context, {bool listen = true}) {
    if (listen) {
      return context
          .dependOnInheritedWidgetOfExactType<GameSessionScope>()
          ?.notifier;
    }
    final element = context
        .getElementForInheritedWidgetOfExactType<GameSessionScope>();
    final scope = element?.widget as GameSessionScope?;
    return scope?.notifier;
  }

  static GameSession of(BuildContext context, {bool listen = true}) {
    final session = maybeOf(context, listen: listen);
    assert(() {
      if (session == null) {
        // Helpful during development without interrupting execution.
        debugPrint(
          'GameSessionScope.of() called with no GameSessionScope in context. '
          'Falling back to a temporary session.',
        );
      }
      return true;
    }());
    return session ?? _fallback;
  }
}
