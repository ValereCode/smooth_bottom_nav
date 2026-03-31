import 'package:flutter/material.dart';
import 'smooth_nav_theme.dart';

/// Renders a small badge (count or dot) positioned top-right of a widget.
class SmoothNavBadge extends StatelessWidget {
  final Widget child;
  final int? count;
  final bool showDot;
  final SmoothNavTheme theme;

  const SmoothNavBadge({
    super.key,
    required this.child,
    required this.theme,
    this.count,
    this.showDot = false,
  });

  bool get _visible => showDot || (count != null && count! > 0);

  @override
  Widget build(BuildContext context) {
    if (!_visible) return child;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          top: -5,
          right: -6,
          child: _BadgeBubble(
            count: count,
            showDot: showDot,
            backgroundColor: theme.badgeBackgroundColor,
            textColor: theme.badgeTextColor,
          ),
        ),
      ],
    );
  }
}

class _BadgeBubble extends StatelessWidget {
  final int? count;
  final bool showDot;
  final Color backgroundColor;
  final Color textColor;

  const _BadgeBubble({
    required this.backgroundColor,
    required this.textColor,
    this.count,
    this.showDot = false,
  });

  @override
  Widget build(BuildContext context) {
    if (showDot && (count == null || count == 0)) {
      // Simple dot
      return Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.black12, width: 1),
        ),
      );
    }

    final label = count != null && count! > 99 ? '99+' : '${count ?? 0}';

    return Container(
      constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          height: 1.2,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
