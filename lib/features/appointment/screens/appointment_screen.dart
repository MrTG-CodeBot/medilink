import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/patient_card.dart';
import '../../../core/widgets/confirmation_dialog.dart';
import '../providers/appointment_provider.dart';
import '../models/appointment.dart';

class AppointmentScreen extends ConsumerWidget {
  const AppointmentScreen({super.key});

  void _confirmCancelAppointment(BuildContext context, WidgetRef ref, Appointment appointment) {
    showDialog(
      context: context,
      builder: (ctx) => ConfirmationDialog(
        title: 'Cancel Appointment',
        content: 'Are you sure you want to cancel the appointment for ${appointment.patientName}?',
        confirmLabel: 'Cancel Appointment',
        isDestructive: true,
        onConfirm: () {
          ref.read(appointmentProvider.notifier).updateStatus(appointment.id, AppointmentStatus.cancelled);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Appointment for ${appointment.patientName} cancelled."),
              backgroundColor: AppColors.error,
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final appointments = ref.watch(appointmentProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Page Title
            Padding(
              padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 20.h, bottom: 8.h),
              child: Text(
                'Schedule',
                style: theme.textTheme.displayMedium?.copyWith(
                  fontSize: 26.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            
            // Subtitle
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                'Track patient telehealth appointments and call history',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                ),
              ),
            ),
            SizedBox(height: 20.h),

            // Appointments List
            Expanded(
              child: appointments.isEmpty
                  ? Center(
                      child: Text(
                        'No appointments scheduled today.',
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 30.h),
                      itemCount: appointments.length,
                      separatorBuilder: (context, index) => SizedBox(height: 16.h),
                      itemBuilder: (context, index) {
                        final appointment = appointments[index];
                        return PatientCard(
                          appointment: appointment,
                          onStartCall: () {
                            context.push('/video-call?appointmentId=${appointment.id}');
                          },
                          onCancel: () => _confirmCancelAppointment(context, ref, appointment),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
