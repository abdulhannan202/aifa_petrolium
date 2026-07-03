import 'package:fbrinvoices/Controller/loginrepo.dart';
import 'package:fbrinvoices/Core/Prefrences.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Views/Report.dart';
import '../Views/Dashboard/dashboardscreen.dart';
import '../Views/FBRStatus Screen/fbrstatusscreen.dart';
import '../Views/notificationscreen.dart';
import '../Views/Userprofile/userprofile.dart';

class NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String title;

  const NavItem({
    required this.icon,
    required this.activeIcon,
    required this.title,
  });
}

// ─── BOTTOM NAV ITEM WIDGET ───────────────────────────────────────────────────

class BottomItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const BottomItem({
    super.key,
    required this.icon,
    required this.activeIcon,
    required this.title,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? const Color(0xFF1565C0) : const Color(0xFFBDBDBD);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Icon(
                isSelected ? activeIcon : icon,
                key: ValueKey(isSelected),
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 10,
                fontWeight:
                isSelected ? FontWeight.w700 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── MAIN SCREEN ─────────────────────────────────────────────────────────────

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

@override
  void initState() {
  WidgetsBinding.instance.addPostFrameCallback((timestamp){
    final user = AppPreferences.getString(AppPreferences.username);
    final pass = AppPreferences.getString(AppPreferences.password);
    context.read<LoginApi>().session(
     context:  context,
      password: pass,
      username: user,
    );
  });
  // TODO: implement initState
    super.initState();
  }

  // ── Nav items config ─────────────────────────────────────────
  static const List<NavItem> _navItems = [
    NavItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home_filled,
      title: 'Home',
    ),
    NavItem(
      icon: Icons.bar_chart_outlined,
      activeIcon: Icons.bar_chart,
      title: 'Reports',
    ),
    // NavItem(
    //   icon: Icons.shield_outlined,
    //   activeIcon: Icons.shield_rounded,
    //   title: 'FBR',
    // ),
    NavItem(
      icon: Icons.notifications_none,
      activeIcon: Icons.notifications_rounded,
      title: 'Alerts',
    ),
    NavItem(
      icon: Icons.person_outline,
      activeIcon: Icons.person_rounded,
      title: 'Profile',
    ),
  ];

  // ── Screens list ─────────────────────────────────────────────
  // Replace placeholders with your actual screen widgets
  static const List<Widget> _screens = [
    DashboardScreen(),      // index 0 – Home
    ReportsScreen(),   // index 1 – Reports  ← replace when ready
    // FbrStatusScreen(),      // index 2 – FBR
    NotificationScreen(),   // index 3 – Alerts
    ProfileScreen(),        // index 4 – Profile
  ];

  void _onNavTap(int index) {
    if (_currentIndex == index) return;
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack keeps all screens alive (no rebuild on switch)
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Container(
      height: 70 + bottomPadding,
      padding: EdgeInsets.only(bottom: bottomPadding),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_navItems.length, (i) {
          final item = _navItems[i];
          return BottomItem(
            icon: item.icon,
            activeIcon: item.activeIcon,
            title: item.title,
            isSelected: _currentIndex == i,
            onTap: () => _onNavTap(i),
          );
        }),
      ),
    );
  }
}

// ─── PLACEHOLDER (delete when you have the Reports screen) ───────────────────

class ReportsPlaceholder extends StatelessWidget {
  const ReportsPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFEFF2F7),
      body: Center(
        child: Text(
          'Reports\nComing Soon',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}