import 'package:flutter/material.dart';

/// A reusable purple gradient background with soft glow highlights.
class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    const List<Color> gradientColors = [
      Color(0xFF0B1020), // deep blue
      Color(0xFF141B2E),
      Color(0xFF1B2036),
    ];
    const String bgAsset = 'assets/bg/app_texture.jpg';
    const bool dark = true;
    return Stack(
      children: [
        // Optional image layer
        Positioned.fill(
          child: Image.asset(
            bgAsset,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const SizedBox.shrink(),
          ),
        ),
        // Base gradient overlay
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: gradientColors.map((c) => c.withOpacity(0.95)).toList(),
              ),
            ),
          ),
        ),
        // Glows vary slightly depending on brightness
        if (dark) ...const [
          _Glow(
            position: Alignment(-0.9, -0.85),
            color: Colors.pinkAccent,
            radius: 260,
            opacity: 0.10,
          ),
          _Glow(
            position: Alignment(0.85, -0.2),
            color: Colors.blueAccent,
            radius: 240,
            opacity: 0.12,
          ),
          _Glow(
            position: Alignment(-0.4, 0.85),
            color: Colors.purpleAccent,
            radius: 280,
            opacity: 0.08,
          ),
        ],

        // Content
        child,
      ],
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow({
    required this.position,
    required this.color,
    required this.radius,
    this.opacity = 0.12,
  });

  final Alignment position;
  final Color color;
  final double radius;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: position,
      child: IgnorePointer(
        ignoring: true,
        child: Container(
          width: radius,
          height: radius,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [color.withOpacity(opacity), Colors.transparent],
            ),
          ),
        ),
      ),
    );
  }
}
