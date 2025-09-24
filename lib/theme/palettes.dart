import 'package:flutter/material.dart';

class AppPalette {
  const AppPalette({
    required this.id,
    required this.name,
    required this.primary,
    required this.brightness,
    required this.gradient,
    this.navBackground,
    this.backgroundAsset,
  });

  final String id;
  final String name;
  final Color primary;
  final Brightness brightness;
  final List<Color> gradient;
  final Color? navBackground; // translucent backdrop color for nav
  final String? backgroundAsset; // optional background texture/image asset
}

class Palettes {
  Palettes._();

  static const AppPalette purpleDark = AppPalette(
    id: 'purple_dark',
    name: 'Tema şîn-mor',
    primary: Color(0xFF673AB7),
    brightness: Brightness.dark,
    gradient: [
      Color(0xFF4A148C),
      Color(0xFF6A1B9A),
      Color(0xFF7E57C2),
      Color(0xFF512DA8),
    ],
    navBackground: Color(0xAA311B92),
  );

  static const AppPalette dark = AppPalette(
    id: 'dark',
    name: 'Tema tarî',
    primary: Color(0xFFBB86FC),
    brightness: Brightness.dark,
    gradient: [Color(0xFF0D0D10), Color(0xFF121218), Color(0xFF151521)],
    navBackground: Color(0xAA111118),
  );

  static const AppPalette gray = AppPalette(
    id: 'gray',
    name: 'Tema rûs',
    primary: Color(0xFF616161),
    brightness: Brightness.light,
    gradient: [Color(0xFFF8F9FB), Color(0xFFF1F3F6)],
    navBackground: Color(0xCCFFFFFF),
  );

  static const AppPalette coral = AppPalette(
    id: 'coral',
    name: 'Tema koral',
    primary: Color(0xFFFF7043),
    brightness: Brightness.light,
    gradient: [Color(0xFFFFE0B2), Color(0xFFFFCCBC)],
    navBackground: Color(0xCCFFF3E0),
  );

  static const AppPalette ocean = AppPalette(
    id: 'ocean',
    name: 'Tema derya',
    primary: Color(0xFF1E88E5),
    brightness: Brightness.light,
    gradient: [Color(0xFFE3F2FD), Color(0xFFBBDEFB)],
    navBackground: Color(0xCCE3F2FD),
  );

  static const AppPalette gold = AppPalette(
    id: 'gold',
    name: 'Tema zerîn',
    primary: Color(0xFFFFB300),
    brightness: Brightness.light,
    gradient: [Color(0xFFFFF8E1), Color(0xFFFFF3CD)],
    navBackground: Color(0xCCFFF8E1),
  );

  static const AppPalette nature = AppPalette(
    id: 'nature',
    name: 'Tema xwezayî',
    primary: Color(0xFF43A047),
    brightness: Brightness.light,
    gradient: [Color(0xFFE8F5E9), Color(0xFFC8E6C9)],
    navBackground: Color(0xCCE8F5E9),
  );

  static const AppPalette rose = AppPalette(
    id: 'rose',
    name: 'Tema gul',
    primary: Color(0xFFE91E63),
    brightness: Brightness.light,
    gradient: [Color(0xFFFCE4EC), Color(0xFFF8BBD0)],
    navBackground: Color(0xCCFCE4EC),
  );

  // Glass neon style similar to the screenshot
  static const AppPalette glass = AppPalette(
    id: 'glass',
    name: 'Tema cam (Glass)',
    primary: Color(0xFF6C63FF),
    brightness: Brightness.dark,
    gradient: [Color(0xFF0B1020), Color(0xFF141B2E), Color(0xFF1B2036)],
    navBackground: Color(0xD90B1020),
    backgroundAsset: 'assets/bg/kurmanji_texture.jpg',
  );

  static const List<AppPalette> all = [
    purpleDark,
    dark,
    gray,
    coral,
    ocean,
    gold,
    nature,
    rose,
    glass,
  ];
}
