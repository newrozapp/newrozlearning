import 'package:flutter/material.dart';
import 'package:newrozlearning/theme/palettes.dart';

class ThemeController extends ChangeNotifier {
  ThemeController({AppPalette? initial})
    : _current = initial ?? Palettes.purpleDark;

  AppPalette _current;
  AppPalette get current => _current;

  void setPalette(AppPalette palette) {
    if (palette.id == _current.id) return;
    _current = palette;
    notifyListeners();
  }
}

class ThemeProvider extends InheritedNotifier<ThemeController> {
  const ThemeProvider({
    super.key,
    required ThemeController controller,
    required super.child,
  }) : super(notifier: controller);

  static ThemeController of(BuildContext context) {
    final provider = context
        .dependOnInheritedWidgetOfExactType<ThemeProvider>();
    assert(provider != null, 'ThemeProvider not found in widget tree');
    return provider!.notifier!;
  }
}
