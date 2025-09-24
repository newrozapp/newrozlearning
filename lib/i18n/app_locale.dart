import 'package:flutter/material.dart';

class AppLocaleController extends ChangeNotifier {
  AppLocaleController({
    required List<Locale> supportedLocales,
    Locale? initial,
    Locale? fallbackLocale,
  }) : _supportedLocales = List.unmodifiable(supportedLocales),
       _fallbackLocale =
           fallbackLocale ??
           (supportedLocales.isNotEmpty
               ? supportedLocales.first
               : const Locale('en')),
       _locale =
           initial ??
           fallbackLocale ??
           (supportedLocales.isNotEmpty
               ? supportedLocales.first
               : const Locale('en'));

  final List<Locale> _supportedLocales;
  final Locale _fallbackLocale;

  Locale _locale;
  Locale get locale => _locale;

  TextDirection get direction =>
      _isRtlLanguage(_locale) ? TextDirection.rtl : TextDirection.ltr;

  void setLocale(Locale locale) {
    final resolved = _resolve(locale);
    if (_locale == resolved) return;
    _locale = resolved;
    notifyListeners();
  }

  void updateFromSystem(Locale? systemLocale) {
    setLocale(systemLocale ?? _fallbackLocale);
  }

  Locale _resolve(Locale locale) {
    final normalized = _normalize(locale);

    for (final candidate in _supportedLocales) {
      if (_localeEquals(candidate, normalized, strict: true)) {
        return candidate;
      }
    }

    for (final candidate in _supportedLocales) {
      if (_localeEquals(candidate, normalized, strict: false)) {
        return candidate;
      }
    }

    final alias = _languageAliases[normalized.languageCode];
    if (alias != null) {
      return _resolve(Locale(alias));
    }

    return _fallbackLocale;
  }

  static Locale _normalize(Locale locale) {
    final language = locale.languageCode.toLowerCase();
    final script = locale.scriptCode?.toLowerCase();
    final country = locale.countryCode?.toUpperCase();
    return Locale.fromSubtags(
      languageCode: language,
      scriptCode: script?.isEmpty ?? true ? null : _capitalize(script!),
      countryCode: country?.isEmpty ?? true ? null : country,
    );
  }

  static bool _localeEquals(Locale a, Locale b, {required bool strict}) {
    final languageMatch =
        a.languageCode.toLowerCase() == b.languageCode.toLowerCase();
    if (!languageMatch) return false;

    if (strict) {
      final scriptMatch =
          (a.scriptCode ?? '').toLowerCase() ==
          (b.scriptCode ?? '').toLowerCase();
      final countryMatch =
          (a.countryCode ?? '').toLowerCase() ==
          (b.countryCode ?? '').toLowerCase();
      return scriptMatch && countryMatch;
    }

    return true;
  }

  static bool _isRtlLanguage(Locale locale) {
    final languageCode = locale.languageCode.toLowerCase();
    if (_rtlLanguageCodes.contains(languageCode)) {
      return true;
    }

    final alias = _languageAliases[languageCode];
    if (alias != null && _rtlLanguageCodes.contains(alias)) {
      return true;
    }

    final scriptCode = locale.scriptCode?.toLowerCase();
    if (scriptCode != null && _rtlScripts.contains(scriptCode)) {
      return true;
    }

    return false;
  }

  static String _capitalize(String value) {
    if (value.isEmpty) return value;
    if (value.length == 1) {
      return value.toUpperCase();
    }
    return value[0].toUpperCase() + value.substring(1);
  }

  static const Map<String, String> _languageAliases = {
    'iw': 'he',
    'ji': 'yi',
    'in': 'id',
    'ckb': 'ku',
  };

  static const Set<String> _rtlLanguageCodes = {
    'ar',
    'fa',
    'he',
    'iw',
    'ps',
    'ur',
    'ckb',
  };

  static const Set<String> _rtlScripts = {'arab', 'hebr', 'syrc', 'thaa'};
}

class AppLocaleProvider extends InheritedNotifier<AppLocaleController> {
  const AppLocaleProvider({
    super.key,
    required AppLocaleController controller,
    required super.child,
  }) : super(notifier: controller);

  static AppLocaleController? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<AppLocaleProvider>()
        ?.notifier;
  }

  static AppLocaleController of(BuildContext context) {
    final controller = maybeOf(context);
    if (controller != null) {
      return controller;
    }
    throw FlutterError(
      'AppLocaleProvider.of() called with a context that does not contain an '
      'AppLocaleProvider. Make sure you wrap your app with AppLocaleProvider '
      'or access it using AppLocaleProvider.maybeOf when optional.',
    );
  }
}
