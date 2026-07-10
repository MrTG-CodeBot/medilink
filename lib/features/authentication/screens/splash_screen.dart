import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../providers/auth_provider.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    // Show splash animation for 2.2 seconds
    await Future.delayed(const Duration(milliseconds: 2200));
    if (!mounted) return;

    final session = ref.read(authProvider);
    if (session != null) {
      context.go('/dashboard');
    } else {
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo Icon Container
            Container(
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.health_and_safety_rounded,
                size: 80.sp,
                color: AppColors.primary,
              ),
            )
                .animate()
                .fade(duration: 800.ms)
                .scale(begin: const Offset(0.5, 0.5), end: const Offset(1.0, 1.0), curve: Curves.easeOutBack, duration: 800.ms)
                .then()
                .shimmer(duration: 1000.ms, color: Colors.white.withOpacity(0.3)),
            
            SizedBox(height: 24.h),
            
            // App Name Text
            Text(
              'CareSync',
              style: TextStyle(
                fontSize: 32.sp,
                fontWeight: FontWeight.w800,
                color: isDark ? AppColors.textPrimaryDark : AppColors.primary,
                letterSpacing: 0.5,
              ),
            )
                .animate()
                .fade(delay: 300.ms, duration: 600.ms)
                .slideY(begin: 0.3, end: 0.0, curve: Curves.easeOutQuad, duration: 600.ms),
            
            SizedBox(height: 8.h),
            
            // Subtitle
            Text(
              'Telehealth Doctor Platform',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                letterSpacing: 0.5,
              ),
            )
                .animate()
                .fade(delay: 500.ms, duration: 600.ms),
          ],
        ),
      ),
    );
  }
}
