import 'package:flutter/material.dart';

class DashTile extends StatelessWidget {
  const DashTile({
    super.key,
    required this.color,
    required this.icon,
    required this.title,
    this.subtitle,
    this.height = 140,
    this.onTap,
    this.centerContent = true,
    this.textColor,
    this.iconColor,
    this.iconSize = 26,
  });

  final Color color;
  final IconData icon;
  final String title;
  final String? subtitle;
  final double height;
  final VoidCallback? onTap;
  final bool centerContent;
  final Color? textColor;
  final Color? iconColor;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final Color effectiveTextColor =
        textColor ??
        (ThemeData.estimateBrightnessForColor(color) == Brightness.dark
            ? Colors.white
            : Colors.black87);
    final Color effectiveIconColor = iconColor ?? effectiveTextColor;

    Widget content = Column(
      mainAxisAlignment: centerContent
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _IconBadge(icon: icon, color: effectiveIconColor, size: iconSize),
        const SizedBox(height: 12),
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: effectiveTextColor,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 6),
          Text(
            subtitle!,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: effectiveTextColor.withOpacity(0.85),
              fontSize: 13,
            ),
          ),
        ],
      ],
    );

    return Material(
      color: color,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: height,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: content,
          ),
        ),
      ),
    );
  }
}

class _IconBadge extends StatelessWidget {
  const _IconBadge({required this.icon, required this.color, this.size = 26});

  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size + 18,
      height: size + 18,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 2),
        color: color.withOpacity(0.12),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.20),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Center(
        child: Icon(icon, size: size, color: color),
      ),
    );
  }
}
