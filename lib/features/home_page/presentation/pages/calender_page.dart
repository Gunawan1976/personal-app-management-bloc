import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/database/models/task_model.dart';
import 'package:vcc_remake_bloc/features/task/presentation/task_bloc/task_bloc.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Icon(Icons.calendar_month, color: const Color(0xFF2E3192), size: 24.w),
            SizedBox(width: 8.w),
            Text(
              'Assistant',
              style: TextStyle(
                color: const Color(0xFF2E3192),
                fontWeight: FontWeight.bold,
                fontSize: 20.sp, // Responsif font
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: CircleAvatar(
              radius: 18.r, // Responsif radius
              backgroundColor: Colors.grey[200],
              child: Text('U', style: TextStyle(color: Colors.black, fontSize: 14.sp)),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w), // Responsif padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Today', style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.bold)),
            Text('${DateFormat("EEEE, dd MMM yyyy").format(DateTime.now())} ', style: TextStyle(fontSize: 18.sp, color: Colors.grey)),
            SizedBox(height: 20.h),

            // Timeline View
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
              ),
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: BlocBuilder<TaskBloc, TaskState>(
                builder: (context, state) {
                  List<TaskModel> tasks = [];
                  if (state is TaskLoaded) {
                    tasks = state.tasks;
                  }

                  if (tasks.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.all(20.w),
                        child: Text("No tasks scheduled.", style: TextStyle(color: Colors.grey)),
                      ),
                    );
                  }

                  return Column(
                    children: tasks.map((task) {
                      String formattedTime = DateFormat('hh:mm a').format(task.time);
                      String formattedDate = DateFormat('dd MMM yyyy').format(task.dueDate);
                      
                      return _buildTimeRow(
                        formattedTime,
                        child: _buildMeetingCard(
                          title: task.title,
                          time: '$formattedDate • $formattedTime',
                          platform: task.category,
                          color: task.priority == 'High' ? Colors.red : const Color(0xFF2E3192),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleTab(String text, {required bool isSelected}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: isSelected ? [BoxShadow(color: Colors.black12, blurRadius: 4.r)] : [],
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.bold,
          color: isSelected ? const Color(0xFF2E3192) : Colors.grey,
        ),
      ),
    );
  }

  Widget _buildTimeRow(String time, {required Widget child}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 50.w, // Penting agar kolom waktu konsisten
            child: Padding(
              padding: EdgeInsets.only(left: 13.w),
              child: Text(time, style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500, fontSize: 12.sp)),
            ),
          ),
          Expanded(child: child),
          SizedBox(width: 10.w),
        ],
      ),
    );
  }

  Widget _buildCurrentTimeIndicator(String time) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Row(
        children: [
          SizedBox(
            width: 80.w,
            child: Padding(
              padding: EdgeInsets.only(left: 16.w),
              child: Text(time, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.sp)),
            ),
          ),
          Expanded(
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                const Divider(color: Colors.red, thickness: 1),
                Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMeetingCard({
    required String title,
    required String time,
    String? platform,
    String? attendees,
    Color color = const Color(0xFF2E3192),
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F9),
        borderRadius: BorderRadius.circular(12.r),
        border: Border(left: BorderSide(color: color, width: 4.w)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(title, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
              ),
              if (platform != null && platform.isNotEmpty)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Text(platform, style: TextStyle(fontSize: 10.sp, color: Colors.blue)),
                ),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Icon(Icons.access_time, size: 14.w, color: Colors.grey),
              SizedBox(width: 4.w),
              Text(time, style: TextStyle(color: Colors.grey, fontSize: 12.sp)),
              if (attendees != null) ...[
                SizedBox(width: 12.w),
                Icon(Icons.people_outline, size: 14.w, color: Colors.grey),
                SizedBox(width: 4.w),
                Text(attendees, style: TextStyle(color: Colors.grey, fontSize: 12.sp)),
              ]
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSimpleCard(IconData icon, String title) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F9),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey, size: 20.w),
          SizedBox(width: 12.w),
          Text(
            title,
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}