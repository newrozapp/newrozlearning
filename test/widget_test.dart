// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:newrozlearning/i18n/app_locale.dart';
import 'package:newrozlearning/main.dart';

void main() {
  testWidgets('MyApp builds with default locale controller', (tester) async {
    final controller = AppLocaleController(
      supportedLocales: const [
        Locale('ku'),
        Locale('ar'),
        Locale('en'),
        Locale('de'),
        Locale('fr'),
      ],
      fallbackLocale: const Locale('ku'),
    );

    await tester.pumpWidget(MyApp(localeController: controller));

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
