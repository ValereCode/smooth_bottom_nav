import 'package:flutter/material.dart';
import 'package:smooth_bottom_nav/smooth_bottom_nav.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmoothBottomNav Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // Pages to display per tab
  static const _pages = [
    _PagePlaceholder(label: 'Échanges', icon: Icons.chat_bubble),
    _PagePlaceholder(label: 'Contacts', icon: Icons.people_outline),
    _PagePlaceholder(label: 'Paramètres', icon: Icons.settings_outlined),
    _PagePlaceholder(label: 'Profil', icon: Icons.person),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111621),
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: SmoothBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        // Dark theme matching the screenshot
        theme: const SmoothNavTheme(
          backgroundColor: Color(0xFF1A1F2E),
          pillColor: Color(0xFF252D42),
          activeColor: Color(0xFF4A9EFF),
          inactiveColor: Color(0xFF8892A4),
          badgeBackgroundColor: Color(0xFF4A9EFF),
          height: 60,
          pillPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          barPadding: EdgeInsets.symmetric(horizontal: 1, vertical: 1),
          iconSize: 24,
          animationDuration: Duration(milliseconds: 280),
          animationCurve: Curves.easeInOutCubic,
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          borderRadius: BorderRadius.all(Radius.circular(48)),
        ),
        items: [
          // Tab 1: Échanges — active icon + badge
          const SmoothNavItem(
            icon: Icons.chat_bubble_outline_rounded,
            activeIcon: Icons.chat_bubble_rounded,
            label: 'Échanges',
            badgeCount: 1,
          ),

          // Tab 2: Contacts
          const SmoothNavItem(
            icon: Icons.person_outline_rounded,
            activeIcon: Icons.person_rounded,
            label: 'Contacts',
          ),

          // Tab 3: Paramètres
          const SmoothNavItem(
            icon: Icons.settings_outlined,
            activeIcon: Icons.settings_rounded,
            label: 'Paramètres',
          ),

          // Tab 4: Profil — avatar widget
          SmoothNavItem.avatar(
            label: 'Profil',
            avatar: const _InitialsAvatar(initials: 'HM'),
          ),
        ],
      ),
    );
  }
}

/// Simple initials avatar, mimicking the "HM" purple circle in the screenshot.
class _InitialsAvatar extends StatelessWidget {
  final String initials;
  final Color color;

  const _InitialsAvatar({
    required this.initials,
    this.color = const Color(0xFF9B59B6),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

/// Placeholder page widget.
class _PagePlaceholder extends StatelessWidget {
  final String label;
  final IconData icon;

  const _PagePlaceholder({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48, color: const Color(0xFF4A9EFF)),
          const SizedBox(height: 12),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
