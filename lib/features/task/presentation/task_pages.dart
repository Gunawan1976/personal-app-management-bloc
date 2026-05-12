import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vcc_remake_bloc/features/task/presentation/task_bloc/task_bloc.dart';
import 'package:vcc_remake_bloc/core/database/models/task_model.dart';
import 'package:intl/intl.dart';

class TaskPages extends StatelessWidget {
  const TaskPages({super.key});

  // Warna kustom berdasarkan desain
  final Color darkBlue = const Color(0xFF1D1B48);
  final Color redColor = const Color(0xFFB3261E);
  final Color borderColor = const Color(0xFFE0E0E0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: Container(
        decoration: BoxDecoration(
          color: darkBlue,
          shape: BoxShape.circle,
        ),
        child: IconButton(
          icon: Icon(Icons.add, color: Colors.white, size: 20.sp),
          onPressed: () {
            context.pushNamed('add-page');
          },
          constraints: const BoxConstraints(),
          padding: EdgeInsets.all(8.w),
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<TaskBloc, TaskState>(
          builder: (context, state) {
            List<TaskModel> allTasks = [];
            if (state is TaskLoaded) {
              allTasks = state.tasks;
            }

            final highPriorityTasks = allTasks.where((t) => t.priority == 'High').toList();
            final otherTasks = allTasks.where((t) => t.priority != 'High').toList();

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(20.w), // Responsive padding
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header (Profil & Setting)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 18.r, // Responsive radius
                                  backgroundImage: const NetworkImage(
                                      'https://i.pravatar.cc/150?img=47'), // Gambar profil dummy
                                ),
                                SizedBox(width: 12.w), // Responsive width
                                Text(
                                  'Assistant',
                                  style: TextStyle(
                                    color: darkBlue,
                                    fontSize: 20.sp, // Responsive font size
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Icon(Icons.settings_outlined, color: darkBlue, size: 24.sp),
                          ],
                        ),
                        SizedBox(height: 24.h), // Responsive height

                        // Title Section
                        Text(
                          'Tasks',
                          style: TextStyle(
                            fontSize: 32.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          'You have ${allTasks.length} active tasks.',
                          style: TextStyle(
                            fontSize: 15.sp,
                            color: Colors.black54,
                          ),
                        ),
                        SizedBox(height: 24.h),

                        // Summary Cards
                        Row(
                          children: [
                            Expanded(
                              child: SummaryCard(
                                title: 'TOTAL TASKS',
                                count: '${allTasks.length}',
                                countColor: redColor,
                                borderColor: borderColor,
                              ),
                            ),
                            SizedBox(width: 16.w),
                            Expanded(
                              child: SummaryCard(
                                title: 'HIGH PRIORITY',
                                count: '${highPriorityTasks.length}',
                                countColor: darkBlue,
                                borderColor: borderColor,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 32.h),

                        // High Priority Section
                        SectionHeader(
                          icon: Icons.flag_outlined,
                          title: 'High Priority',
                          color: redColor,
                        ),
                        SizedBox(height: 16.h),
                        if (highPriorityTasks.isEmpty)
                          Text('No high priority tasks.', style: TextStyle(color: Colors.grey)),
                        ...highPriorityTasks.map((task) => Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: TaskCard(
                            title: task.title,
                            time: DateFormat('hh:mm a').format(task.time),
                            borderColor: borderColor,
                          ),
                        )).toList(),

                        SizedBox(height: 24.h),
                        Divider(color: const Color(0xFFEEEEEE), thickness: 1.h),
                        SizedBox(height: 24.h),

                        // Upcoming Section
                        SectionHeader(
                          icon: Icons.calendar_today_outlined,
                          title: 'Other Tasks',
                          color: darkBlue,
                        ),
                        SizedBox(height: 16.h),
                        if (otherTasks.isEmpty)
                          Text('No other tasks.', style: TextStyle(color: Colors.grey)),
                        ...otherTasks.map((task) => Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: TaskCard(
                            title: task.title,
                            tag: DateFormat('dd MMM yyyy').format(task.dueDate),
                            tagBgColor: const Color(0xFFF0F0F0),
                            tagTextColor: Colors.black87,
                            borderColor: borderColor,
                          ),
                        )).toList(),
                      ],
                    ),
                  ),
                ),

                // Bottom Input Field (Note: It's better to navigate to add_page from here, or we can leave it as UI mockup)
                // Padding(
                //   padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 20.h),
                //   child: Container(
                //     padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                //     decoration: BoxDecoration(
                //       color: Colors.white,
                //       borderRadius: BorderRadius.circular(30.r),
                //       border: Border.all(color: borderColor),
                //     ),
                //     child: Row(
                //       children: [
                //         Expanded(
                //           child: TextField(
                //             readOnly: true, // Make it readonly to just open AddPage on tap if they want
                //             style: TextStyle(fontSize: 14.sp),
                //             decoration: InputDecoration(
                //               hintText: 'Add a new task (use the Add screen)...',
                //               hintStyle: TextStyle(
                //                 color: Colors.grey.shade500,
                //                 fontSize: 14.sp,
                //               ),
                //               border: InputBorder.none,
                //               isDense: true,
                //               contentPadding: EdgeInsets.symmetric(vertical: 12.h),
                //             ),
                //           ),
                //         ),
                //         Container(
                //           decoration: BoxDecoration(
                //             color: darkBlue,
                //             shape: BoxShape.circle,
                //           ),
                //           child: IconButton(
                //             icon: Icon(Icons.add, color: Colors.white, size: 20.sp),
                //             onPressed: () {
                //               context.pushNamed('add-page');
                //             },
                //             constraints: const BoxConstraints(),
                //             padding: EdgeInsets.all(8.w),
                //           ),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class SummaryCard extends StatelessWidget {
  final String title;
  final String count;
  final Color countColor;
  final Color borderColor;

  const SummaryCard({
    super.key,
    required this.title,
    required this.count,
    required this.countColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black54,
              letterSpacing: 0.5,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            count,
            style: TextStyle(
              fontSize: 28.sp,
              fontWeight: FontWeight.bold,
              color: countColor,
            ),
          ),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const SectionHeader({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20.sp),
        SizedBox(width: 8.w),
        Text(
          title,
          style: TextStyle(
            color: color,
            fontSize: 15.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class TaskCard extends StatelessWidget {
  final String title;
  final String? time;
  final String? tag;
  final Color? tagBgColor;
  final Color? tagTextColor;
  final Color borderColor;

  const TaskCard({
    super.key,
    required this.title,
    this.time,
    this.tag,
    this.tagBgColor,
    this.tagTextColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Checkbox (Custom design using Container to match outline style)
          Container(
            margin: EdgeInsets.only(top: 2.h, right: 12.w),
            width: 20.w,
            height: 20.w, // Using .w for both to keep it a perfect square
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.r),
              border: Border.all(color: Colors.grey.shade400, width: 1.5.w),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 8.h),

                // Menampilkan Waktu (dengan icon) ATAU Tag (kotak warna)
                if (time != null && time!.isNotEmpty)
                  Row(
                    children: [
                      Icon(Icons.calendar_today_outlined,
                          size: 14.sp, color: Colors.grey.shade600),
                      SizedBox(width: 6.w),
                      Text(
                        time!,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  )
                else if (tag != null && tag!.isNotEmpty)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: tagBgColor,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Text(
                      tag!,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: tagTextColor,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}