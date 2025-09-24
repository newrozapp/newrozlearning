import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'data/subject_vocab_data.dart';
import 'i18n/app_locale.dart';
import 'screens/home_path_screen.dart';
import 'screens/subject_vocab_list_screen.dart';
import 'screens/subject_vocab_play_screen.dart';
import 'screens/subscription_screen.dart';
import 'screens/theme_settings_screen.dart';
import 'screens/uploads_screen.dart';
import 'screens/vocabulary_screen.dart';
import 'services/game_session.dart';
import 'theme/app_theme.dart';
import 'widgets/app_background.dart';

void main() => runApp(const MyApp());

class AppRoutes {
  AppRoutes._();

  static const String subjectVocabList = '/subject-vocab/list';
  static const String subjectVocabPlay = '/subject-vocab/play';
  static const String subscription = '/subscription';
  static const String themeSettings = '/settings/theme';
  static const String uploads = '/uploads';
  static const String vocabulary = '/vocabulary';
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, this.localeController, this.session});

  final AppLocaleController? localeController;
  final GameSession? session;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  static const List<Locale> _supportedLocales = [
    Locale('ar'),
    Locale('ku'),
    Locale('en'),
    Locale('de'),
    Locale('fr'),
  ];

  late final GameSession _session;
  late final AppLocaleController _localeController;
  late final bool _ownsSession;
  late final bool _ownsLocaleController;

  @override
  void initState() {
    super.initState();
    _ownsSession = widget.session == null;
    _ownsLocaleController = widget.localeController == null;
    _session = widget.session ?? GameSession();
    _localeController =
        widget.localeController ??
        AppLocaleController(
          supportedLocales: _supportedLocales,
          fallbackLocale: const Locale('ar'),
        );
  }

  @override
  void dispose() {
    if (_ownsSession) {
      _session.dispose();
    }
    if (_ownsLocaleController) {
      _localeController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppLocaleProvider(
      controller: _localeController,
      child: GameSessionScope(
        notifier: _session,
        child: AnimatedBuilder(
          animation: _localeController,
          builder: (context, _) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Newroz Learning',
              theme: AppTheme.theme,
              locale: _localeController.locale,
              supportedLocales: _supportedLocales,
              routes: {
                AppRoutes.subjectVocabList: (_) =>
                    const SubjectVocabListScreen(),
                AppRoutes.subscription: (_) => const SubscriptionScreen(),
                AppRoutes.themeSettings: (_) => const ThemeSettingsScreen(),
                AppRoutes.uploads: (_) => const UploadsScreen(),
                AppRoutes.vocabulary: (_) => const VocabularyScreen(),
              },
              onGenerateRoute: (settings) {
                switch (settings.name) {
                  case AppRoutes.subjectVocabPlay:
                    final subject =
                        settings.arguments as SubjectVocab? ??
                        subjectsVocab.first;
                    return MaterialPageRoute(
                      builder: (_) => SubjectVocabPlayScreen(subject: subject),
                      settings: settings,
                    );
                }
                return null;
              },
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              builder: (context, child) {
                final controller = AppLocaleProvider.of(context);
                return Directionality(
                  textDirection: controller.direction,
                  child: AppBackground(child: child ?? const SizedBox.shrink()),
                );
              },
              home: const HomePathScreen(),
            );
          },
        ),
      ),
    );
  }
}
