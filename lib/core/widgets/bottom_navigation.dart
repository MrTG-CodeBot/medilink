import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';

class MainBottomNavigationShell extends StatelessWidget {
  final Widget child;

  const MainBottomNavigationShell({
    super.key,
    required this.child,
  });

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/dashboard')) return 0;
    if (location.startsWith('/appointments')) return 1;
    if (location.startsWith('/notes')) return 2;
    if (location.startsWith('/settings')) return 3;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/dashboard');
        break;
      case 1:
        context.go('/appointments');
        break;
      case 2:
        context.go('/notes');
        break;
      case 3:
        context.go('/settings');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = _calculateSelectedIndex(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: child,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: isDark ? AppColors.borderDark : AppColors.borderLight,
              width: 1,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) => _onItemTapped(index, context),
          backgroundColor: isDark ? AppColors.cardDark : AppColors.cardLight,
          indicatorColor: AppColors.primary.withOpacity(0.15),
          elevation: 0,
          height: 65.h,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.grid_view_rounded, size: 24),
              selectedIcon: Icon(Icons.grid_view_rounded, color: AppColors.primary, size: 24),
              label: 'Dashboard',
            ),
            NavigationDestination(
              icon: Icon(Icons.calendar_today_rounded, size: 24),
              selectedIcon: Icon(Icons.calendar_today_rounded, color: AppColors.primary, size: 24),
              label: 'Appointments',
            ),
            NavigationDestination(
              icon: Icon(Icons.description_rounded, size: 24),
              selectedIcon: Icon(Icons.description_rounded, color: AppColors.primary, size: 24),
              label: 'Notes',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_rounded, size: 24),
              selectedIcon: Icon(Icons.person_rounded, color: AppColors.primary, size: 24),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
