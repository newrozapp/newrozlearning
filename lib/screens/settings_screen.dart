import 'package:flutter/material.dart';
import 'package:newrozlearning/i18n/app_locale.dart';
import 'package:newrozlearning/i18n/strings.dart';
import 'package:newrozlearning/screens/auth_screen.dart';
import 'package:newrozlearning/screens/help_screen.dart';
import 'package:newrozlearning/screens/about_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localeController = AppLocaleProvider.maybeOf(context);
    final currentLocale = localeController?.locale ?? const Locale('en');
    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'nav.settings'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            value: true,
            onChanged: (_) {},
            title: Text(tr(context, 'settings.notifications')),
            secondary: const Icon(Icons.notifications_active_outlined),
          ),
          const Divider(height: 24),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(tr(context, 'settings.language')),
            subtitle: Text(
              '${tr(context, 'settings.current')}: ${currentLocale.languageCode}',
            ),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => _showLanguageSheet(context),
          ),
          const SizedBox(height: 12),
          const Divider(height: 24),
          ListTile(
            leading: const Icon(Icons.person_outline_rounded),
            title: Text(tr(context, 'title.account', fallback: 'Account')),
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const AuthScreen())),
            trailing: const Icon(Icons.chevron_left),
          ),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.help_outline),
            title: Text(tr(context, 'title.help', fallback: 'Help')),
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const HelpScreen())),
            trailing: const Icon(Icons.chevron_left),
          ),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(tr(context, 'title.about', fallback: 'About')),
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const AboutScreen())),
            trailing: const Icon(Icons.chevron_left),
          ),
        ],
      ),
    );
  }
}

void _showLanguageSheet(BuildContext context) {
  final controller = AppLocaleProvider.maybeOf(context);
  showModalBottomSheet(
    context: context,
    builder: (_) {
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _langTile(
              context,
              tr(context, 'lang.ku'),
              const Locale('ku'),
              controller,
            ),
            _langTile(
              context,
              tr(context, 'lang.ar'),
              const Locale('ar'),
              controller,
            ),
            _langTile(
              context,
              tr(context, 'lang.en'),
              const Locale('en'),
              controller,
            ),
            _langTile(
              context,
              tr(context, 'lang.de'),
              const Locale('de'),
              controller,
            ),
            _langTile(
              context,
              tr(context, 'lang.fr'),
              const Locale('fr'),
              controller,
            ),
            const SizedBox(height: 8),
          ],
        ),
      );
    },
  );
}

Widget _langTile(
  BuildContext context,
  String label,
  Locale locale,
  AppLocaleController? controller,
) {
  final isCurrent = controller?.locale == locale;
  return ListTile(
    leading: Icon(
      isCurrent ? Icons.radio_button_checked : Icons.radio_button_off,
    ),
    title: Text(label),
    onTap: () {
      controller?.setLocale(locale);
      Navigator.pop(context);
    },
  );
}
