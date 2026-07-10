import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/doctor_card.dart';
import '../../../core/widgets/confirmation_dialog.dart';
import '../../authentication/providers/auth_provider.dart';
import '../../authentication/models/doctor.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => ConfirmationDialog(
        title: 'Sign Out',
        content: 'Are you sure you want to logout from CareSync?',
        confirmLabel: 'Logout',
        isDestructive: true,
        onConfirm: () async {
          await ref.read(authProvider.notifier).logout();
          if (context.mounted) {
            context.go('/login');
          }
        },
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.health_and_safety_rounded, color: AppColors.primary),
            SizedBox(width: 8),
            Text('About CareSync'),
          ],
        ),
        content: const Text(
          'CareSync is a premium Telehealth Doctor Platform designed to provide doctors with offline schedule lists, clinical note tracking, and low-latency local loopback WebRTC calling. Built with enterprise standards in Flutter.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showPrivacyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.lock_rounded, color: AppColors.primary),
            SizedBox(width: 8),
            Text('Privacy Policy'),
          ],
        ),
        content: const SingleChildScrollView(
          child: Text(
            'At CareSync, your security is our priority. All local clinical notes, session states, and configuration parameters are stored offline using high-performance Hive database storage. WebRTC streams are run locally on-device without data leakage.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Agree & Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final session = ref.watch(authProvider);
    final settings = ref.watch(settingsProvider);
    final settingsNotifier = ref.read(settingsProvider.notifier);

    // Mock Doctor details if session is empty
    final doctor = session?.doctor ?? const Doctor(
      name: 'Dr. John Carter',
      email: 'doctor@caresync.com',
      avatarUrl: '',
      specialization: 'Cardiologist',
    );

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Settings',
                style: theme.textTheme.displayMedium?.copyWith(
                  fontSize: 26.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20.h),

              // Profile Card
              DoctorCard(doctor: doctor),
              SizedBox(height: 28.h),

              // Settings Items List
              Container(
                decoration: BoxDecoration(
                  color: isDark ? AppColors.cardDark : Colors.white,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isDark ? AppColors.borderDark : AppColors.borderLight,
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    // Dark Mode Toggle
                    SwitchListTile.adaptive(
                      title: const Text('Dark Theme'),
                      subtitle: const Text('Adjust visual appearance'),
                      value: settings.isDarkModeEnabled,
                      activeColor: AppColors.primary,
                      onChanged: (value) {
                        settingsNotifier.toggleDarkMode(value);
                      },
                      secondary: Icon(
                        settings.isDarkModeEnabled ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                        color: AppColors.primary,
                      ),
                    ),
                    Divider(height: 1, color: isDark ? AppColors.borderDark : AppColors.borderLight),

                    // About Tile
                    ListTile(
                      leading: const Icon(Icons.info_outline_rounded, color: AppColors.primary),
                      title: const Text('About CareSync'),
                      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                      onTap: () => _showAboutDialog(context),
                    ),
                    Divider(height: 1, color: isDark ? AppColors.borderDark : AppColors.borderLight),

                    // Privacy Policy Tile
                    ListTile(
                      leading: const Icon(Icons.security_rounded, color: AppColors.primary),
                      title: const Text('Privacy Policy'),
                      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                      onTap: () => _showPrivacyDialog(context),
                    ),
                    Divider(height: 1, color: isDark ? AppColors.borderDark : AppColors.borderLight),

                    // Logout Tile
                    ListTile(
                      leading: const Icon(Icons.logout_rounded, color: AppColors.error),
                      title: Text(
                        'Logout',
                        style: TextStyle(
                          color: AppColors.error,
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                        ),
                      ),
                      onTap: () => _showLogoutDialog(context, ref),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32.h),

              // Version display
              Center(
                child: Text(
                  'CareSync Telehealth • Version 1.0.0',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
