import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/statistic_card.dart';
import '../../../core/widgets/patient_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../authentication/providers/auth_provider.dart';
import '../../appointment/providers/appointment_provider.dart';
import '../../appointment/models/appointment.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  String _formatTodayDate() {
    final days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    final months = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
    final now = DateTime.now();
    
    // Safety check for weekday bounds
    final weekdayStr = now.weekday >= 1 && now.weekday <= 7 ? days[now.weekday - 1] : '';
    final monthStr = now.month >= 1 && now.month <= 12 ? months[now.month - 1] : '';
    
    return '$weekdayStr, $monthStr ${now.day}, ${now.year}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final session = ref.watch(authProvider);
    final appointments = ref.watch(appointmentProvider);
    final aptNotifier = ref.read(appointmentProvider.notifier);

    final doctorName = session?.doctor.name ?? 'Dr. John Carter';

    // Get the first confirmed or unconfirmed appointment for "Recent Appointment"
    final nextAppointment = appointments.firstWhere(
      (e) => e.status != AppointmentStatus.cancelled,
      orElse: () => appointments.first,
    );

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good Morning,',
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        doctorName,
                        style: theme.textTheme.displayMedium?.copyWith(
                          fontSize: 26.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    radius: 26.r,
                    backgroundColor: AppColors.primary.withOpacity(0.1),
                    child: Text(
                      doctorName.split(' ').last[0],
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),

              // Date Chip
              Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.cardDark : Colors.white,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(
                    color: isDark ? AppColors.borderDark : AppColors.borderLight,
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      size: 14.sp,
                      color: AppColors.primary,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      _formatTodayDate(),
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 28.h),

              // Statistics Section
              SectionHeader(title: 'Overview Statistics'),
              SizedBox(height: 12.h),
              
              // Stats Grid
              LayoutBuilder(
                builder: (context, constraints) {
                  final double width = constraints.maxWidth;
                  
                  return GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: width > 600 ? 4 : 2,
                    childAspectRatio: width > 600 ? 1.6 : 1.5,
                    crossAxisSpacing: 12.w,
                    mainAxisSpacing: 12.h,
                    children: [
                      StatisticCard(
                        title: "Today's Schedule",
                        value: "${aptNotifier.totalAppointments}",
                        icon: Icons.calendar_month_rounded,
                        color: AppColors.primary,
                      ),
                      StatisticCard(
                        title: 'Completed',
                        value: "${aptNotifier.completedSessions}",
                        icon: Icons.check_circle_rounded,
                        color: AppColors.success,
                      ),
                      StatisticCard(
                        title: 'Pending Action',
                        value: "${aptNotifier.pendingAppointments}",
                        icon: Icons.pending_actions_rounded,
                        color: AppColors.warning,
                      ),
                      StatisticCard(
                        title: 'Cancelled',
                        value: "${aptNotifier.cancelledAppointments}",
                        icon: Icons.cancel_rounded,
                        color: AppColors.error,
                      ),
                    ],
                  );
                },
              ),
              SizedBox(height: 28.h),

              // Quick Actions
              SectionHeader(title: 'Quick Actions'),
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildActionButton(
                    context,
                    label: 'Appointments',
                    icon: Icons.calendar_month_rounded,
                    onTap: () => context.go('/appointments'),
                  ),
                  _buildActionButton(
                    context,
                    label: 'Session Notes',
                    icon: Icons.note_alt_rounded,
                    onTap: () => context.go('/notes'),
                  ),
                  _buildActionButton(
                    context,
                    label: 'Video Call',
                    icon: Icons.videocam_rounded,
                    onTap: () {
                      if (nextAppointment.status == AppointmentStatus.confirmed) {
                        context.push('/video-call?appointmentId=${nextAppointment.id}');
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('No active confirmed appointments for video call.'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    },
                  ),
                  _buildActionButton(
                    context,
                    label: 'Settings',
                    icon: Icons.settings_rounded,
                    onTap: () => context.go('/settings'),
                  ),
                ],
              ),
              SizedBox(height: 28.h),

              // Recent Upcoming Appointment
              SectionHeader(
                title: 'Next Appointment',
                actionText: 'View All',
                onActionPressed: () => context.go('/appointments'),
              ),
              SizedBox(height: 12.h),
              PatientCard(
                appointment: nextAppointment,
                onStartCall: () {
                  context.push('/video-call?appointmentId=${nextAppointment.id}');
                },
                onCancel: () {
                  aptNotifier.updateStatus(nextAppointment.id, AppointmentStatus.cancelled);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Expanded(
      child: Column(
        children: [
          Material(
            color: isDark ? AppColors.cardDark : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
              side: BorderSide(
                color: isDark ? AppColors.borderDark : AppColors.borderLight,
                width: 1,
              ),
            ),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(16.r),
              child: Container(
                width: 56.w,
                height: 56.w,
                alignment: Alignment.center,
                child: Icon(
                  icon,
                  color: AppColors.primary,
                  size: 24.sp,
                ),
              ),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
