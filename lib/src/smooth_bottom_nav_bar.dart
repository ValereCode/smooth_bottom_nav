import 'package:flutter/material.dart';
import 'smooth_nav_item.dart';
import 'smooth_nav_theme.dart';
import 'smooth_nav_badge.dart';

/// A customizable bottom navigation bar with:
/// - Animated pill/capsule indicator for the active item
/// - Badge / dot notification support
/// - Avatar / custom widget items
/// - Fully themeable via [SmoothNavTheme]
///
/// Example:
/// ```dart
/// SmoothBottomNavBar(
///   currentIndex: _index,
///   onTap: (i) => setState(() => _index = i),
///   items: const [
///     SmoothNavItem(icon: Icons.chat_bubble, label: 'Échanges', badgeCount: 1),
///     SmoothNavItem(icon: Icons.person_outline, label: 'Contacts'),
///     SmoothNavItem(icon: Icons.settings_outlined, label: 'Paramètres'),
///   ],
/// )
/// ```
class SmoothBottomNavBar extends StatefulWidget {
  /// The items displayed in the navigation bar.
  final List<SmoothNavItem> items;

  /// Index of the currently selected item.
  final int currentIndex;

  /// Called when an item is tapped.
  final ValueChanged<int> onTap;

  /// Visual theme for the bar. Defaults to [SmoothNavTheme] (dark).
  final SmoothNavTheme theme;

  /// Whether to add bottom padding for safe area (home indicator).
  final bool useSafeArea;

  const SmoothBottomNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.theme = const SmoothNavTheme(),
    this.useSafeArea = true,
  }) : assert(items.length >= 2, 'SmoothBottomNavBar requires at least 2 items.');

  @override
  State<SmoothBottomNavBar> createState() => _SmoothBottomNavBarState();
}

class _SmoothBottomNavBarState extends State<SmoothBottomNavBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  int _previousIndex = 0;

  @override
  void initState() {
    super.initState();
    _previousIndex = widget.currentIndex;
    _controller = AnimationController(
      vsync: this,
      duration: widget.theme.animationDuration,
    )..value = 1.0;

    _scaleAnim = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.92), weight: 30),
      TweenSequenceItem(tween: Tween(begin: 0.92, end: 1.0), weight: 70),
    ]).animate(CurvedAnimation(parent: _controller, curve: widget.theme.animationCurve));
  }

  @override
  void didUpdateWidget(SmoothBottomNavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _previousIndex = oldWidget.currentIndex;
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap(int index) {
    if (index == widget.currentIndex) return;
    widget.onTap(index);
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme;
    final bottomPadding = widget.useSafeArea
        ? MediaQuery.of(context).padding.bottom
        : 0.0;

    // Outer Material is transparent so the Scaffold background shows through
    // the margin area and below the safe area (home indicator zone).
    return Material(
      color: Colors.transparent,
      child: SizedBox(
        height: theme.height + theme.margin.vertical + bottomPadding,
        child: Padding(
          padding: EdgeInsets.only(
            top: theme.margin.top,
            left: theme.margin.left,
            right: theme.margin.right,
            bottom: bottomPadding,
          ),
          child: Material(
            elevation: theme.elevation,
            color: theme.backgroundColor,
            borderRadius: theme.borderRadius,
            clipBehavior: Clip.antiAlias,
            child: SizedBox(
              height: theme.height,
              child: Padding(
                padding: theme.barPadding,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(widget.items.length, (index) {
                    final isActive = index == widget.currentIndex;
                    return Expanded(
                      child: _SmoothNavItemTile(
                        item: widget.items[index],
                        isActive: isActive,
                        theme: theme,
                        scaleAnim: isActive
                            ? _scaleAnim
                            : const AlwaysStoppedAnimation(1.0),
                        onTap: () => _handleTap(index),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Internal widget for each nav item tile.
class _SmoothNavItemTile extends StatelessWidget {
  final SmoothNavItem item;
  final bool isActive;
  final SmoothNavTheme theme;
  final Animation<double> scaleAnim;
  final VoidCallback onTap;

  const _SmoothNavItemTile({
    required this.item,
    required this.isActive,
    required this.theme,
    required this.scaleAnim,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedBuilder(
        animation: scaleAnim,
        builder: (context, child) => Transform.scale(
          scale: scaleAnim.value,
          child: child,
        ),
        child: Center(
          child: AnimatedContainer(
            duration: theme.animationDuration,
            curve: theme.animationCurve,
            padding: isActive ? theme.pillPadding : EdgeInsets.zero,
            decoration: BoxDecoration(
              color: isActive ? theme.pillColor : Colors.transparent,
              borderRadius: BorderRadius.circular(theme.pillBorderRadius),
            ),
            child: _ItemContent(
              item: item,
              isActive: isActive,
              theme: theme,
            ),
          ),
        ),
      ),
    );
  }
}

/// Icon + label column with optional badge.
class _ItemContent extends StatelessWidget {
  final SmoothNavItem item;
  final bool isActive;
  final SmoothNavTheme theme;

  const _ItemContent({
    required this.item,
    required this.isActive,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive ? theme.activeColor : theme.inactiveColor;

    Widget iconWidget;

    // Determine the icon or custom widget to display
    if (item.customWidget != null || item.activeCustomWidget != null) {
      // Custom widget path (e.g. avatar)
      final raw = (isActive && item.activeCustomWidget != null)
          ? item.activeCustomWidget!
          : item.customWidget!;

      iconWidget = SizedBox(
        width: theme.iconSize + 4,
        height: theme.iconSize + 4,
        child: raw,
      );
    } else {
      // Standard icon path
      final iconData = (isActive && item.activeIcon != null)
          ? item.activeIcon!
          : item.icon!;

      iconWidget = Icon(
        iconData,
        color: color,
        size: theme.iconSize,
      );
    }

    // Wrap with badge if needed
    final badgedIcon = SmoothNavBadge(
      theme: theme,
      count: item.badgeCount,
      showDot: item.showDot,
      child: iconWidget,
    );

    final defaultActive = TextStyle(
      color: theme.activeColor,
      fontSize: 12,
      fontWeight: FontWeight.w600,
    );
    final defaultInactive = TextStyle(
      color: theme.inactiveColor,
      fontSize: 12,
      fontWeight: FontWeight.w400,
    );

    final labelStyle = isActive
        ? (theme.activeLabelStyle ?? defaultActive)
        : (theme.inactiveLabelStyle ?? defaultInactive);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        badgedIcon,
        SizedBox(height: theme.iconLabelSpacing),
        AnimatedDefaultTextStyle(
          style: labelStyle,
          duration: theme.animationDuration,
          curve: theme.animationCurve,
          child: Text(item.label, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}
