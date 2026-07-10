import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../features/appointment/models/appointment.dart';
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';
import 'status_chip.dart';
import 'primary_button.dart';
import 'secondary_button.dart';

class PatientCard extends StatelessWidget {
  final Appointment appointment;
  final VoidCallback? onStartCall;
  final VoidCallback? onCancel;

  const PatientCard({
    super.key,
    required this.appointment,
    this.onStartCall,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      elevation: 2,
      shadowColor: isDark ? Colors.transparent : Colors.black.withOpacity(0.04),
      color: isDark ? AppColors.cardDark : AppColors.cardLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        side: BorderSide(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
          width: 1,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(18.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row: Avatar, Info, Status Chip
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 28.r,
                  backgroundColor: AppColors.primary.withOpacity(0.1),
                  child: Text(
                    appointment.patientName.split(' ').map((s) => s[0]).join(),
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        appointment.patientName,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        'Patient ID: ${appointment.patientId}',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                StatusChip(status: appointment.status),
              ],
            ),
            SizedBox(height: 16.h),
            
            // Divider
            Divider(
              color: isDark ? AppColors.borderDark : AppColors.borderLight,
              height: 1,
            ),
            SizedBox(height: 16.h),

            // Middle section: Patient attributes
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoColumn('Age & Gender', '${appointment.age} yrs / ${appointment.gender}', Icons.person_outline_rounded, isDark),
                _buildInfoColumn('Phone Number', appointment.phone, Icons.phone_outlined, isDark),
              ],
            ),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoColumn('Appointment Date', appointment.date, Icons.calendar_today_rounded, isDark),
                _buildInfoColumn('Schedule Time', appointment.time, Icons.access_time_rounded, isDark),
              ],
            ),
            SizedBox(height: 20.h),

            // Action Buttons
            if (appointment.status == AppointmentStatus.confirmed)
              PrimaryButton(
                text: 'Start Video Call',
                onPressed: onStartCall,
                icon: Icons.videocam_rounded,
              )
            else if (appointment.status == AppointmentStatus.unconfirmed)
              SecondaryButton(
                text: 'Cancel Appointment',
                onPressed: onCancel,
                icon: Icons.cancel_rounded,
              )
            else
              PrimaryButton(
                text: 'Appointment Cancelled',
                onPressed: null,
                backgroundColor: isDark ? AppColors.borderDark : AppColors.grey300,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoColumn(String label, String value, IconData icon, bool isDark) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 18.sp,
            color: AppColors.primary,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
