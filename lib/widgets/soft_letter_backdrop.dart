import 'package:flutter/material.dart';

/// A soft, eye-friendly overlay used behind alphabet pages.
/// It gently lightens the global background without changing the app theme.
class SoftLetterBackdrop extends StatelessWidget {
  const SoftLetterBackdrop({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: const [
        // Subtle light wash gradient
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x33FFFFFF), // 20% white
                  Color(0x1FFFFFFF), // 12% white
                  Color(0x14FFFFFF), // 8% white
                ],
              ),
            ),
          ),
        ),
        _MistBlob(
          alignment: Alignment(-0.9, -0.8),
          color: Colors.white,
          radius: 280,
          opacity: 0.10,
        ),
        _MistBlob(
          alignment: Alignment(0.85, -0.2),
          color: Colors.white,
          radius: 220,
          opacity: 0.08,
        ),
        _MistBlob(
          alignment: Alignment(-0.4, 0.85),
          color: Colors.white,
          radius: 240,
          opacity: 0.06,
        ),
      ],
    );
  }
}

class _MistBlob extends StatelessWidget {
  const _MistBlob({
    required this.alignment,
    required this.color,
    required this.radius,
    this.opacity = 0.1,
  });

  final Alignment alignment;
  final Color color;
  final double radius;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: IgnorePointer(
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
