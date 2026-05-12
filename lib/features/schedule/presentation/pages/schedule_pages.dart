import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/database/models/task_model.dart';
import 'package:vcc_remake_bloc/features/task/presentation/task_bloc/task_bloc.dart';
import 'package:intl/intl.dart';

class SchedulePages extends StatelessWidget {
  SchedulePages({super.key});

  final Color primaryColor = const Color(0xFF1B1A55);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // floatingActionButton:
      // CircleAvatar(
      //   backgroundColor: primaryColor,
      //   radius: 20.r,
      //   child: Icon(Icons.mic, color: Colors.white, size: 20.sp),
      // ),
      body: SafeArea(
        child: Stack(
          children: [
            // Main Scrollable Content
            SingleChildScrollView(
              padding: EdgeInsets.only(
                left: 20.w,
                right: 20.w,
                top: 20.h,
                bottom: 100.h, // Provides space for bottom input bar
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  SizedBox(height: 30.h),
                  _buildGreeting(context),
                  _buildMeetingCard(),
                  // SizedBox(height: 16.h),
                  // _buildCommuteCard(),
                  SizedBox(height: 30.h),
                  _buildTopTasks(context),
                ],
              ),
            ),
            // Bottom Input Bar Fixed at Bottom
            // Align(
            //   alignment: Alignment.bottomCenter,
            //   child: _buildBottomInputBar(),
            // ),
          ],
        ),
      ),
    );
  }

  // --- WIDGETS ---

  Widget _buildHeader() {
    return Row(
      children: [
        CircleAvatar(
          radius: 18.r,
          backgroundImage: const NetworkImage(
            'https://randomuser.me/api/portraits/women/44.jpg',
          ), // Placeholder
        ),
        SizedBox(width: 12.w),
        Text(
          'Assistant',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: primaryColor,
          ),
        ),
        const Spacer(),
        Icon(Icons.settings_outlined, color: Colors.black87, size: 24.sp),
      ],
    );
  }

  Widget _buildGreeting(BuildContext context) {
    return BlocBuilder<TaskBloc, TaskState>(
      builder: (context, state) {
        int taskCount = 0;
        if (state is TaskLoaded) {
          taskCount = state.tasks.length;
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good morning, Alex.',
              style: TextStyle(
                fontSize: 32.sp,
                fontWeight: FontWeight.w800,
                color: Colors.black87,
                letterSpacing: -0.5,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'You have 1 meeting and $taskCount tasks today.',
              style: TextStyle(
                fontSize: 16.sp,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildMeetingCard() {
    return BlocBuilder<TaskBloc, TaskState>(
      builder: (context, state) {
        if (state is! TaskLoaded) return const SizedBox.shrink();

        final now = DateTime.now();
        // Find tasks that are upcoming (in the future) and within the next 1 hour
        final upcomingTasks = state.tasks.where((task) {
          final difference = task.time.difference(now);
          // Is it in the future, but less than or equal to 60 minutes away?
          return difference.inMinutes >= 0 && difference.inMinutes <= 60;
        }).toList();

        // Sort to get the absolute closest one
        upcomingTasks.sort((a, b) => a.time.compareTo(b.time));

        if (upcomingTasks.isEmpty) {
          return const SizedBox.shrink();
        }

        final upcomingTask = upcomingTasks.first;
        final differenceInMinutes = upcomingTask.time.difference(now).inMinutes;

        return Padding(
          padding: EdgeInsets.only(top: 24.h),
          child: Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.access_time,
                                size: 16.sp,
                                color: primaryColor,
                              ),
                              SizedBox(width: 6.w),
                              Text(
                                differenceInMinutes == 0
                                    ? 'Now'
                                    : 'In $differenceInMinutes minutes',
                                style: TextStyle(
                                  color: primaryColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            upcomingTask.title,
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),
                    // Date
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Column(
                        children: [
                          Text(
                            DateFormat(
                              'MMM',
                            ).format(upcomingTask.dueDate).toUpperCase(),
                            style: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            DateFormat('dd').format(upcomingTask.dueDate),
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
                Row(
                  children: [
                    // Avatar Stack
                    SizedBox(
                      width: 45.w,
                      height: 24.h,
                      child: Stack(
                        children: [
                          Positioned(
                            left: 0,
                            child: CircleAvatar(
                              radius: 12.r,
                              backgroundImage: const NetworkImage(
                                'https://randomuser.me/api/portraits/men/32.jpg',
                              ),
                            ),
                          ),
                          Positioned(
                            left: 16.w,
                            child: CircleAvatar(
                              radius: 12.r,
                              backgroundImage: const NetworkImage(
                                'https://randomuser.me/api/portraits/women/32.jpg',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        upcomingTask.description?.isNotEmpty == true
                            ? upcomingTask.description!
                            : 'No additional details',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 13.sp,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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

  Widget _buildCommuteCard() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Commute',
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              Icon(
                Icons.directions_car_outlined,
                color: Colors.grey[500],
                size: 24.sp,
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '24',
                style: TextStyle(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(width: 4.w),
              Text(
                'min',
                style: TextStyle(fontSize: 16.sp, color: Colors.grey[600]),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Icon(Icons.trending_down, size: 16.sp, color: Colors.green[700]),
              SizedBox(width: 4.w),
              Text(
                'Lighter traffic than usual',
                style: TextStyle(color: Colors.green[700], fontSize: 13.sp),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopTasks(BuildContext context) {
    return BlocBuilder<TaskBloc, TaskState>(
      builder: (context, state) {
        List<TaskModel> topTasks = [];
        if (state is TaskLoaded) {
          topTasks = state.tasks.take(3).toList();
        }

        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Top Tasks',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      'View all',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Icon(Icons.arrow_forward, size: 16.sp, color: primaryColor),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: topTasks.isEmpty
                    ? [
                        Padding(
                          padding: EdgeInsets.all(20.w),
                          child: Text(
                            "No tasks available.",
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ),
                      ]
                    : topTasks.map((task) {
                        return Column(
                          children: [
                            _buildTaskItem(
                              title: task.title,
                              isHighPriority: task.priority == 'High',
                              subtitle: task.priority == 'High'
                                  ? 'High Priority'
                                  : 'Due ${DateFormat('dd MMM').format(task.dueDate)}, ${DateFormat('hh:mm a').format(task.time)}',
                            ),
                            if (task != topTasks.last)
                              Divider(height: 1.h, color: Colors.grey.shade200),
                          ],
                        );
                      }).toList(),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTaskItem({
    required String title,
    required bool isHighPriority,
    required String subtitle,
  }) {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.radio_button_unchecked,
            color: Colors.grey[400],
            size: 24.sp,
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 6.h),
                Row(
                  children: [
                    if (isHighPriority) ...[
                      Icon(
                        Icons.error_outline,
                        size: 14.sp,
                        color: Colors.red[700],
                      ),
                      SizedBox(width: 4.w),
                    ],
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: isHighPriority
                            ? Colors.red[700]
                            : Colors.grey[600],
                        fontWeight: isHighPriority
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomInputBar() {
    return Container(
      margin: EdgeInsets.all(20.w),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10.r,
            offset: Offset(0, 4.h),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(Icons.add, color: Colors.grey[600], size: 24.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Ask Assistant to schedule, rem...',
                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 15.sp),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          CircleAvatar(
            backgroundColor: primaryColor,
            radius: 20.r,
            child: Icon(Icons.mic, color: Colors.white, size: 20.sp),
          ),
        ],
      ),
    );
  }
}
