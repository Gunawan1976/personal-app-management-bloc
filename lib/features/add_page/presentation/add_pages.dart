import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../core/database/models/task_model.dart';
import '../../task/presentation/task_bloc/task_bloc.dart';

class AddPages extends StatefulWidget {
  const AddPages({Key? key}) : super(key: key);

  @override
  State<AddPages> createState() => _AddPagesState();
}

class _AddPagesState extends State<AddPages> {
  // State variables for interactivity
  String _selectedPriority = 'Medium';
  String _selectedCategory = 'Work';
  bool _isReminderSet = true;

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  // Custom Colors based on the design
  final Color primaryDarkBlue = const Color(0xFF1B195A);
  final Color backgroundGrey = const Color(0xFFF4F6FB);
  final Color surfaceWhite = Colors.white;
  final Color inputFillGrey = const Color(0xFFF1F3F6);
  final Color textGrey = const Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundGrey,
      appBar: AppBar(
        backgroundColor: surfaceWhite,
        elevation: 0,
        leading: const SizedBox(),
        leadingWidth: 0,
        title: Center(
          child: Text(
            'New Task',
            style: TextStyle(
              color: primaryDarkBlue,
              fontWeight: FontWeight.bold,
              fontSize: 18.sp,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (_titleController.text.isEmpty || _selectedDate == null || _selectedTime == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please enter title, date, and time.')),
                );
                return;
              }
              
              final timeDateTime = DateTime(
                _selectedDate!.year,
                _selectedDate!.month,
                _selectedDate!.day,
                _selectedTime!.hour,
                _selectedTime!.minute,
              );

              final task = TaskModel(
                title: _titleController.text,
                description: _descController.text,
                dueDate: _selectedDate!,
                time: timeDateTime,
                priority: _selectedPriority,
                category: _selectedCategory,
                isReminderSet: _isReminderSet,
              );
              context.read<TaskBloc>().add(AddTask(task));
              Navigator.pop(context);
            },
            child: Text(
              'Save',
              style: TextStyle(
                color: primaryDarkBlue,
                fontWeight: FontWeight.bold,
                fontSize: 16.sp,
              ),
            ),
          ),
          SizedBox(width: 8.w),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Task Title Input
            TextField(
              controller: _titleController,
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.w600,
                color: primaryDarkBlue,
              ),
              decoration: InputDecoration(
                hintText: 'What needs to be done?',
                hintStyle: TextStyle(
                  color: primaryDarkBlue.withOpacity(0.3),
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w600,
                ),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: primaryDarkBlue, width: 2.h),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: primaryDarkBlue, width: 2.h),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 12.h),
              ),
            ),
            SizedBox(height: 24.h),

            // Description Card
            _buildOutlinedCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader(Icons.notes, 'Description'),
                  SizedBox(height: 12.h),
                  TextField(
                    controller: _descController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: 'Add details or notes...',
                      hintStyle: TextStyle(color: textGrey, fontSize: 14.sp),
                      filled: true,
                      fillColor: inputFillGrey,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.all(16.w),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Due Date Card
            _buildOutlinedCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader(Icons.calendar_today_outlined, 'Due Date'),
                  SizedBox(height: 12.h),
                  _buildIconInputField(
                    'mm/dd/yyyy', 
                    Icons.calendar_today, 
                    controller: _dateController,
                    onTap: () async {
                      final selectedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (selectedDate != null) {
                        setState(() {
                          _selectedDate = selectedDate;
                          _dateController.text = DateFormat('dd MMM yyyy').format(selectedDate);
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Time Card
            _buildOutlinedCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader(Icons.access_time, 'Time'),
                  SizedBox(height: 12.h),
                  _buildIconInputField(
                    '--:-- --', 
                    Icons.access_time, 
                    controller: _timeController,
                    onTap: () async {
                      final selectedTime = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                      if (selectedTime != null && context.mounted) {
                        setState(() {
                          _selectedTime = selectedTime;
                          _timeController.text = selectedTime.format(context);
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Complex Bottom Card (Priority, Category, Reminder)
            _buildOutlinedCard(
              padding: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Priority Section
                  Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSectionHeader(Icons.flag_outlined, 'Priority'),
                        SizedBox(height: 12.h),
                        _buildPrioritySelector(),
                      ],
                    ),
                  ),
                  Divider(height: 1.h),

                  // Category Section
                  Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSectionHeader(Icons.folder_outlined, 'Category'),
                        SizedBox(height: 12.h),
                        _buildCategoryChips(),
                      ],
                    ),
                  ),
                  Divider(height: 1.h),

                  // Reminder Section
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildSectionHeader(Icons.notifications_none, 'Set Reminder'),
                        Switch(
                          value: _isReminderSet,
                          activeColor: surfaceWhite,
                          activeTrackColor: primaryDarkBlue,
                          onChanged: (value) {
                            setState(() {
                              _isReminderSet = value;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildOutlinedCard({required Widget child, EdgeInsetsGeometry? padding}) {
    return Container(
      padding: padding ?? EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.withOpacity(0.2), width: 1.w),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8.r,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, size: 20.w, color: const Color(0xFF4B5563)),
        SizedBox(width: 8.w),
        Text(
          title,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF374151),
          ),
        ),
      ],
    );
  }

  Widget _buildIconInputField(String hint, IconData icon, {TextEditingController? controller, VoidCallback? onTap}) {
    return TextField(
      controller: controller,
      readOnly: onTap != null,
      onTap: onTap,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: textGrey, fontSize: 14.sp),
        filled: true,
        fillColor: inputFillGrey,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        suffixIcon: Icon(icon, color: const Color(0xFF111827), size: 20.w),
      ),
    );
  }

  Widget _buildPrioritySelector() {
    final priorities = ['Low', 'Medium', 'High'];
    return Container(
      height: 40.h,
      decoration: BoxDecoration(
        color: inputFillGrey,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: priorities.map((priority) {
          final isSelected = _selectedPriority == priority;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedPriority = priority;
                });
              },
              child: Container(
                margin: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  color: isSelected ? surfaceWhite : Colors.transparent,
                  borderRadius: BorderRadius.circular(6.r),
                  boxShadow: isSelected
                      ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 4.r,
                      offset: Offset(0, 2.h),
                    )
                  ]
                      : [],
                ),
                alignment: Alignment.center,
                child: Text(
                  priority,
                  style: TextStyle(
                    color: isSelected ? primaryDarkBlue : textGrey,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    fontSize: 13.sp,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCategoryChips() {
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: [
        _buildChip('Work', Icons.work_outline, true),
        _buildChip('Personal', Icons.person_outline, false),
        _buildChip('Shopping', Icons.shopping_cart_outlined, false),
        _buildAddCategoryBtn(),
      ],
    );
  }

  Widget _buildChip(String label, IconData icon, bool isWork) {
    final isSelected = _selectedCategory == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategory = label;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? primaryDarkBlue.withOpacity(0.05) : inputFillGrey,
          borderRadius: BorderRadius.circular(20.r),
          border: isSelected
              ? Border.all(color: primaryDarkBlue, width: 1.w)
              : Border.all(color: Colors.transparent, width: 1.w),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16.w,
              color: isSelected ? primaryDarkBlue : textGrey,
            ),
            SizedBox(width: 6.w),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? primaryDarkBlue : textGrey,
                fontSize: 13.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddCategoryBtn() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: Colors.grey.shade400,
          style: BorderStyle.solid,
          width: 1.w,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.add, size: 16.w, color: textGrey),
          SizedBox(width: 4.w),
          Text(
            'Add New',
            style: TextStyle(
              color: textGrey,
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}