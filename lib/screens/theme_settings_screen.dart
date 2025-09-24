import 'package:flutter/material.dart';
import 'package:newrozlearning/theme/palettes.dart';
import 'package:newrozlearning/theme/theme_controller.dart';

class ThemeSettingsScreen extends StatelessWidget {
  const ThemeSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ThemeProvider.of(context);
    final currentId = controller.current.id;

    return Scaffold(
      appBar: AppBar(title: const Text('Mîhengên tema')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _SectionTitle(title: 'Tema standard'),
          const SizedBox(height: 12),
          _PaletteGrid(
            palettes: const [
              Palettes.purpleDark,
              Palettes.dark,
              Palettes.gray,
              Palettes.coral,
            ],
            currentId: currentId,
            onTap: controller.setPalette,
          ),
          const SizedBox(height: 20),
          const _SectionTitle(title: 'Tema taybet'),
          const SizedBox(height: 12),
          _PaletteGrid(
            palettes: const [
              Palettes.glass,
              Palettes.ocean,
              Palettes.gold,
              Palettes.nature,
              Palettes.rose,
            ],
            currentId: currentId,
            onTap: controller.setPalette,
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [Text(title, style: Theme.of(context).textTheme.titleLarge)],
    );
  }
}

class _PaletteGrid extends StatelessWidget {
  const _PaletteGrid({
    required this.palettes,
    required this.currentId,
    required this.onTap,
  });
  final List<AppPalette> palettes;
  final String currentId;
  final void Function(AppPalette) onTap;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: palettes.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.8,
      ),
      itemBuilder: (context, index) {
        final p = palettes[index];
        final selected = p.id == currentId;
        return _PaletteCard(
          palette: p,
          selected: selected,
          onTap: () => onTap(p),
        );
      },
    );
  }
}

class _PaletteCard extends StatelessWidget {
  const _PaletteCard({
    required this.palette,
    required this.selected,
    required this.onTap,
  });
  final AppPalette palette;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final border = selected
        ? Border.all(color: Theme.of(context).colorScheme.primary, width: 2)
        : null;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: border,
            gradient: LinearGradient(
              colors: palette.gradient,
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: _colorSwatches(palette),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Text(
                    palette.name,
                    style: TextStyle(
                      color: palette.brightness == Brightness.dark
                          ? Colors.white
                          : Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (selected)
                  Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.all(6),
                      child: const Icon(
                        Icons.check_circle,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _colorSwatches(AppPalette p) {
    final swatches = [p.gradient.first, p.primary];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final c in swatches) ...[
          Container(
            width: 28,
            height: 28,
            margin: const EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              color: c,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ],
      ],
    );
  }
}
