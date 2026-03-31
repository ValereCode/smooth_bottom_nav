import 'package:flutter/widgets.dart';

/// Represents a single item in the [SmoothBottomNavBar].
class SmoothNavItem {
  /// Icon displayed when the item is **inactive**.
  final IconData? icon;

  /// Icon displayed when the item is **active**.
  /// Falls back to [icon] if not provided.
  final IconData? activeIcon;

  /// Text label shown below the icon.
  final String label;

  /// Optional badge count (e.g. unread messages).
  /// Set to `0` or leave null to hide the badge.
  final int? badgeCount;

  /// Whether to show a dot badge (ignores [badgeCount]).
  final bool showDot;

  /// Replaces the icon with a fully custom widget (e.g. avatar, image).
  /// When provided, [icon] / [activeIcon] are ignored.
  final Widget? customWidget;

  /// Replaces the icon with a different custom widget when active.
  /// Falls back to [customWidget] if not provided.
  final Widget? activeCustomWidget;

  const SmoothNavItem({
    this.icon,
    this.activeIcon,
    required this.label,
    this.badgeCount,
    this.showDot = false,
    this.customWidget,
    this.activeCustomWidget,
  }) : assert(
          icon != null || customWidget != null,
          'Provide either an icon or a customWidget.',
        );

  /// Convenience constructor for avatar-style items (e.g. profile tab).
  factory SmoothNavItem.avatar({
    required String label,
    required Widget avatar,
    int? badgeCount,
    bool showDot = false,
  }) {
    return SmoothNavItem(
      label: label,
      customWidget: avatar,
      badgeCount: badgeCount,
      showDot: showDot,
    );
  }

  SmoothNavItem copyWith({
    IconData? icon,
    IconData? activeIcon,
    String? label,
    int? badgeCount,
    bool? showDot,
    Widget? customWidget,
    Widget? activeCustomWidget,
  }) {
    return SmoothNavItem(
      icon: icon ?? this.icon,
      activeIcon: activeIcon ?? this.activeIcon,
      label: label ?? this.label,
      badgeCount: badgeCount ?? this.badgeCount,
      showDot: showDot ?? this.showDot,
      customWidget: customWidget ?? this.customWidget,
      activeCustomWidget: activeCustomWidget ?? this.activeCustomWidget,
    );
  }
}
