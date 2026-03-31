import 'package:flutter/material.dart';

/// Theme data for [SmoothBottomNavBar].
/// All values have sensible defaults matching the dark messenger design.
class SmoothNavTheme {
  /// Background color of the entire nav bar.
  final Color backgroundColor;

  /// Color of the pill/capsule behind the active item.
  final Color pillColor;

  /// Color applied to the active icon and label.
  final Color activeColor;

  /// Color applied to inactive icons and labels.
  final Color inactiveColor;

  /// Badge background color.
  final Color badgeBackgroundColor;

  /// Badge text color.
  final Color badgeTextColor;

  /// Text style for the active label.
  final TextStyle? activeLabelStyle;

  /// Text style for inactive labels.
  final TextStyle? inactiveLabelStyle;

  /// Height of the nav bar (excludes system bottom padding).
  final double height;

  /// Border radius of the pill indicator.
  final double pillBorderRadius;

  /// Horizontal padding inside the pill around the item content.
  final EdgeInsets pillPadding;

  /// Padding around the entire nav bar content.
  final EdgeInsets barPadding;

  /// Icon size.
  final double iconSize;

  /// Gap between icon and label.
  final double iconLabelSpacing;

  /// Duration of the slide/fade animation.
  final Duration animationDuration;

  /// Animation curve.
  final Curve animationCurve;

  /// Elevation / shadow under the bar.
  final double elevation;

  /// Optional top border on the nav bar.
  final BorderSide? topBorder;

  /// Outer margin around the nav bar (creates a floating effect).
  /// The Scaffold background will show through the margin area.
  final EdgeInsets margin;

  /// Border radius of the nav bar container itself.
  final BorderRadius borderRadius;

  const SmoothNavTheme({
    this.backgroundColor = const Color(0xFF1A1F2E),
    this.pillColor = const Color(0xFF252D42),
    this.activeColor = const Color(0xFF4A9EFF),
    this.inactiveColor = const Color(0xFF8892A4),
    this.badgeBackgroundColor = const Color(0xFF4A9EFF),
    this.badgeTextColor = Colors.white,
    this.activeLabelStyle,
    this.inactiveLabelStyle,
    this.height = 64.0,
    this.pillBorderRadius = 28.0,
    this.pillPadding = const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    this.barPadding = const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
    this.iconSize = 24.0,
    this.iconLabelSpacing = 4.0,
    this.animationDuration = const Duration(milliseconds: 300),
    this.animationCurve = Curves.easeInOutCubic,
    this.elevation = 0,
    this.topBorder,
    this.margin = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    this.borderRadius = const BorderRadius.all(Radius.circular(28)),
  });

  /// A light theme variant.
  factory SmoothNavTheme.light() {
    return const SmoothNavTheme(
      backgroundColor: Color(0xFFF5F7FA),
      pillColor: Color(0xFFE8EDFB),
      activeColor: Color(0xFF3B82F6),
      inactiveColor: Color(0xFF9CA3AF),
      badgeBackgroundColor: Color(0xFF3B82F6),
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      borderRadius: BorderRadius.all(Radius.circular(28)),
    );
  }

  SmoothNavTheme copyWith({
    Color? backgroundColor,
    Color? pillColor,
    Color? activeColor,
    Color? inactiveColor,
    Color? badgeBackgroundColor,
    Color? badgeTextColor,
    TextStyle? activeLabelStyle,
    TextStyle? inactiveLabelStyle,
    double? height,
    double? pillBorderRadius,
    EdgeInsets? pillPadding,
    EdgeInsets? barPadding,
    double? iconSize,
    double? iconLabelSpacing,
    Duration? animationDuration,
    Curve? animationCurve,
    double? elevation,
    BorderSide? topBorder,
    EdgeInsets? margin,
    BorderRadius? borderRadius,
  }) {
    return SmoothNavTheme(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      pillColor: pillColor ?? this.pillColor,
      activeColor: activeColor ?? this.activeColor,
      inactiveColor: inactiveColor ?? this.inactiveColor,
      badgeBackgroundColor: badgeBackgroundColor ?? this.badgeBackgroundColor,
      badgeTextColor: badgeTextColor ?? this.badgeTextColor,
      activeLabelStyle: activeLabelStyle ?? this.activeLabelStyle,
      inactiveLabelStyle: inactiveLabelStyle ?? this.inactiveLabelStyle,
      height: height ?? this.height,
      pillBorderRadius: pillBorderRadius ?? this.pillBorderRadius,
      pillPadding: pillPadding ?? this.pillPadding,
      barPadding: barPadding ?? this.barPadding,
      iconSize: iconSize ?? this.iconSize,
      iconLabelSpacing: iconLabelSpacing ?? this.iconLabelSpacing,
      animationDuration: animationDuration ?? this.animationDuration,
      animationCurve: animationCurve ?? this.animationCurve,
      elevation: elevation ?? this.elevation,
      topBorder: topBorder ?? this.topBorder,
      margin: margin ?? this.margin,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }
}
