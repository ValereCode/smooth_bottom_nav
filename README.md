# smooth_bottom_nav

A highly customizable Flutter bottom navigation bar with a **smooth pill/capsule indicator**, badge support, avatar items, and fluid animations.

---

## Preview

| Dark (default) | Light |
|---|---|
| Active item gets a rounded pill background | Same behaviour on white |

---

## Features

- 🎯 **Animated pill indicator** slides and scales on tab change
- 🔴 **Badge / dot** notifications per item
- 🧑 **Avatar / custom widget** support (e.g. profile photo or initials)
- 🎨 **Fully themeable** via `SmoothNavTheme`
- 📱 **Safe area** aware (handles home indicator)
- ✅ Supports 2–6 items

---

## Installation

```yaml
dependencies:
  smooth_bottom_nav: ^0.1.0
```

---

## Quick Start

```dart
import 'package:smooth_bottom_nav/smooth_bottom_nav.dart';

Scaffold(
  bottomNavigationBar: SmoothBottomNavBar(
    currentIndex: _currentIndex,
    onTap: (i) => setState(() => _currentIndex = i),
    items: [
      const SmoothNavItem(
        icon: Icons.chat_bubble_outline_rounded,
        activeIcon: Icons.chat_bubble_rounded,
        label: 'Échanges',
        badgeCount: 3,
      ),
      const SmoothNavItem(
        icon: Icons.person_outline_rounded,
        activeIcon: Icons.person_rounded,
        label: 'Contacts',
      ),
      const SmoothNavItem(
        icon: Icons.settings_outlined,
        activeIcon: Icons.settings_rounded,
        label: 'Paramètres',
      ),
      SmoothNavItem.avatar(
        label: 'Profil',
        avatar: const CircleAvatar(
          backgroundColor: Color(0xFF9B59B6),
          child: Text('HM', style: TextStyle(color: Colors.white, fontSize: 11)),
        ),
      ),
    ],
  ),
);
```

---

## Theming

```dart
SmoothBottomNavBar(
  theme: const SmoothNavTheme(
    backgroundColor: Color(0xFF1A1F2E),   // Bar background
    pillColor: Color(0xFF252D42),          // Active pill background
    activeColor: Color(0xFF4A9EFF),        // Active icon & label color
    inactiveColor: Color(0xFF8892A4),      // Inactive icon & label color
    badgeBackgroundColor: Color(0xFF4A9EFF),
    height: 68,
    pillBorderRadius: 28,
    pillPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
    animationDuration: Duration(milliseconds: 280),
    animationCurve: Curves.easeInOutCubic,
  ),
  // ...
)
```

### Light theme shortcut

```dart
theme: SmoothNavTheme.light(),
```

---

## SmoothNavItem API

| Property | Type | Description |
|---|---|---|
| `icon` | `IconData?` | Icon when inactive |
| `activeIcon` | `IconData?` | Icon when active (falls back to `icon`) |
| `label` | `String` | Text label below icon |
| `badgeCount` | `int?` | Number badge (hidden when 0 or null) |
| `showDot` | `bool` | Show a dot badge instead of count |
| `customWidget` | `Widget?` | Replace icon with a custom widget |
| `activeCustomWidget` | `Widget?` | Custom widget when active |

### `SmoothNavItem.avatar` constructor

```dart
SmoothNavItem.avatar(
  label: 'Profil',
  avatar: CircleAvatar(...),
  badgeCount: 2,
)
```

---

## SmoothNavTheme API

| Property | Default | Description |
|---|---|---|
| `backgroundColor` | `#1A1F2E` | Bar background |
| `pillColor` | `#252D42` | Active pill color |
| `activeColor` | `#4A9EFF` | Active icon/label color |
| `inactiveColor` | `#8892A4` | Inactive icon/label color |
| `height` | `64` | Bar height (excluding safe area) |
| `pillBorderRadius` | `28` | Pill corner radius |
| `pillPadding` | `h:20 v:8` | Padding inside the pill |
| `iconSize` | `24` | Icon size |
| `animationDuration` | `300ms` | Tab switch animation duration |
| `animationCurve` | `easeInOutCubic` | Animation easing |
| `elevation` | `0` | Shadow elevation |
| `topBorder` | `null` | Optional top divider |
