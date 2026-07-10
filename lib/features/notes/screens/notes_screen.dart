import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/search_field.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/confirmation_dialog.dart';
import '../providers/notes_provider.dart';
import '../models/session_note.dart';

class NotesScreen extends ConsumerStatefulWidget {
  const NotesScreen({super.key});

  @override
  ConsumerState<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends ConsumerState<NotesScreen> {
  final _searchController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  String _formatDateTime(DateTime dt) {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final hour = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    final min = dt.minute.toString().padLeft(2, '0');
    
    return '${months[dt.month - 1]} ${dt.day}, ${dt.year} • ${hour.toString().padLeft(2, '0')}:$min $period';
  }

  void _showAddEditNoteDialog(BuildContext context, {SessionNote? note}) {
    final isEdit = note != null;
    _titleController.text = isEdit ? note.title : '';
    _descController.text = isEdit ? note.description : '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final isDark = Theme.of(ctx).brightness == Brightness.dark;
        
        return Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.cardDark : AppColors.cardLight,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(AppConstants.borderRadius.r),
              topRight: Radius.circular(AppConstants.borderRadius.r),
            ),
          ),
          padding: EdgeInsets.only(
            left: 20.w,
            right: 20.w,
            top: 24.h,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24.h,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isEdit ? 'Edit Clinical Note' : 'Add Clinical Note',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Navigator.of(ctx).pop(),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                
                // Title Field
                TextFormField(
                  controller: _titleController,
                  validator: (value) => value == null || value.trim().isEmpty ? 'Title is required' : null,
                  style: TextStyle(fontSize: 15.sp),
                  decoration: const InputDecoration(
                    labelText: 'Patient Name & Title',
                    hintText: 'e.g. Emma Wilson - Followup',
                  ),
                ),
                SizedBox(height: 16.h),
                
                // Description Field
                TextFormField(
                  controller: _descController,
                  validator: (value) => value == null || value.trim().isEmpty ? 'Description is required' : null,
                  maxLines: 5,
                  minLines: 3,
                  style: TextStyle(fontSize: 15.sp),
                  decoration: const InputDecoration(
                    labelText: 'Clinical Notes & Diagnosis',
                    hintText: 'Enter clinical description here...',
                    alignLabelWithHint: true,
                  ),
                ),
                SizedBox(height: 24.h),
                
                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                        ),
                        child: const Text('Cancel'),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            final notifier = ref.read(notesProvider.notifier);
                            if (isEdit) {
                              notifier.editNote(note.id, _titleController.text, _descController.text);
                            } else {
                              notifier.addNote(_titleController.text, _descController.text);
                            }
                            Navigator.of(ctx).pop();
                            
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(isEdit ? 'Note updated successfully.' : 'Note added successfully.'),
                                backgroundColor: AppColors.success,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                        ),
                        child: Text(isEdit ? 'Save Changes' : 'Create Note'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _confirmDeleteNote(BuildContext context, SessionNote note) {
    showDialog(
      context: context,
      builder: (ctx) => ConfirmationDialog(
        title: 'Delete Clinical Note',
        content: 'Are you sure you want to delete the clinical note for "${note.title}"? This action is permanent.',
        confirmLabel: 'Delete',
        isDestructive: true,
        onConfirm: () {
          ref.read(notesProvider.notifier).deleteNote(note.id);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Clinical note deleted.'),
              backgroundColor: AppColors.error,
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final filteredNotes = ref.watch(filteredNotesProvider);
    final sortAscending = ref.watch(sortAscendingProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Header
            Padding(
              padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 20.h, bottom: 8.h),
              child: Text(
                'Clinical Notes',
                style: theme.textTheme.displayMedium?.copyWith(
                  fontSize: 26.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                'Manage patient diagnoses, consult history, and prescriptions',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                ),
              ),
            ),
            SizedBox(height: 20.h),

            // Search Bar & Sort Toggle Row
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                children: [
                  Expanded(
                    child: SearchField(
                      hintText: 'Search notes...',
                      controller: _searchController,
                      onChanged: (val) {
                        ref.read(searchQueryProvider.notifier).state = val;
                      },
                      onClear: () {
                        ref.read(searchQueryProvider.notifier).state = '';
                      },
                    ),
                  ),
                  SizedBox(width: 12.w),
                  
                  // Sorting Toggle Button
                  Material(
                    color: isDark ? AppColors.cardDark : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppConstants.borderRadius.r),
                      side: BorderSide(
                        color: isDark ? AppColors.borderDark : AppColors.borderLight,
                        width: 1,
                      ),
                    ),
                    child: InkWell(
                      onTap: () {
                        ref.read(sortAscendingProvider.notifier).state = !sortAscending;
                      },
                      borderRadius: BorderRadius.circular(AppConstants.borderRadius.r),
                      child: Container(
                        height: 48.h,
                        padding: EdgeInsets.symmetric(horizontal: 14.w),
                        child: Row(
                          children: [
                            Icon(
                              sortAscending ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
                              size: 18.sp,
                              color: AppColors.primary,
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              'Date',
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.bold,
                                color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),

            // Notes List or Empty State
            Expanded(
              child: filteredNotes.isEmpty
                  ? EmptyState(
                      icon: Icons.note_alt_outlined,
                      title: _searchController.text.isNotEmpty ? 'No Notes Found' : 'No Clinical Notes Yet',
                      description: _searchController.text.isNotEmpty
                          ? 'Try refining your search terms to locate the patient note.'
                          : 'Write down diagnoses and prescription notes for patients.',
                      buttonText: _searchController.text.isNotEmpty ? 'Clear Search' : 'Add Clinical Note',
                      onButtonPressed: () {
                        if (_searchController.text.isNotEmpty) {
                          _searchController.clear();
                          ref.read(searchQueryProvider.notifier).state = '';
                        } else {
                          _showAddEditNoteDialog(context);
                        }
                      },
                    )
                  : ListView.separated(
                      padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 80.h),
                      itemCount: filteredNotes.length,
                      separatorBuilder: (context, index) => SizedBox(height: 14.h),
                      itemBuilder: (context, index) {
                        final note = filteredNotes[index];
                        return Card(
                          elevation: 1,
                          color: isDark ? AppColors.cardDark : AppColors.cardLight,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppConstants.borderRadius.r),
                            side: BorderSide(
                              color: isDark ? AppColors.borderDark : AppColors.borderLight,
                              width: 1,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(16.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Title and action icons
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        note.title,
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.bold,
                                          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        IconButton(
                                          icon: Icon(Icons.edit_outlined, size: 18.sp, color: AppColors.primary),
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                          onPressed: () => _showAddEditNoteDialog(context, note: note),
                                        ),
                                        SizedBox(width: 12.w),
                                        IconButton(
                                          icon: Icon(Icons.delete_outline_rounded, size: 18.sp, color: AppColors.error),
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                          onPressed: () => _confirmDeleteNote(context, note),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8.h),
                                
                                // Description
                                Text(
                                  note.description,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                    height: 1.4,
                                  ),
                                ),
                                SizedBox(height: 12.h),
                                
                                // Created date footer
                                Row(
                                  children: [
                                    Icon(
                                      Icons.access_time_rounded,
                                      size: 12.sp,
                                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                    ),
                                    SizedBox(width: 6.w),
                                    Text(
                                      _formatDateTime(note.createdTime),
                                      style: TextStyle(
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.w500,
                                        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        onPressed: () => _showAddEditNoteDialog(context),
        child: const Icon(Icons.add_rounded, size: 28),
      ),
    );
  }
}
