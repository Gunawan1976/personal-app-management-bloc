import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // Warna Utama dari desain
  final Color primaryNavy = const Color(0xFF1B1B4A);
  final Color activeGreen = const Color(0xFF186F4D);
  final Color textGrey = const Color(0xFF6B7280);
  final Color borderLight = const Color(0xFFE5E7EB);

  // State untuk Toggle dan Checkbox
  bool isGoogleCalendarActive = true;
  bool isSlackActive = true;
  bool isDailyBriefing = true;
  bool isUrgentTask = true;
  bool isWeeklySummary = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: _buildHeader(),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitleSection(),

            SizedBox(height: 24.h),

            // Bagian Active Integrations
            Text(
              "Active Integrations",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: primaryNavy,
              ),
            ),
            SizedBox(height: 16.h),
            _buildIntegrationCard(
              icon: Icons.calendar_month_outlined,
              iconBgColor: const Color(0xFFF3F4F6),
              iconColor: Colors.blueAccent,
              title: "Google Calendar",
              description:
              "Syncs your upcoming events and meeting schedules directly into your daily briefing.",
              isActive: isGoogleCalendarActive,
              onToggle: (val) =>
                  setState(() => isGoogleCalendarActive = val),
            ),
            SizedBox(height: 16.h),
            _buildIntegrationCard(
              icon: Icons.tag,
              iconBgColor: const Color(0xFF4A154B),
              iconColor: Colors.white,
              title: "Slack",
              description:
              "Allows the assistant to summarize threads, draft replies, and notify you of urgent mentions.",
              isActive: isSlackActive,
              onToggle: (val) => setState(() => isSlackActive = val),
            ),
            SizedBox(height: 16.h),
            _buildConnectNewServiceButton(),

            SizedBox(height: 32.h),

            // Bagian General Settings
            Text(
              "General Settings",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: primaryNavy,
              ),
            ),
            SizedBox(height: 16.h),
            _buildGeneralSettingsBox(),

            SizedBox(height: 32.h),

            // Tombol Bawah
            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryNavy,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: Text(
                  "Save Preferences",
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 12.h),
            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: borderLight, width: 1.5.w),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: Text(
                  "Sign Out",
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: primaryNavy,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 24.h), // Extra padding at bottom for safety
          ],
        ),
      ),
    );
  }

  // --- KOMPONEN UI ---

  Widget _buildHeader() {
    return Row(
      children: [
        CircleAvatar(
          radius: 16.r,
          backgroundImage: const NetworkImage(
            'https://i.pravatar.cc/100?img=11',
          ),
        ),
        SizedBox(width: 12.w),
        Text(
          "Assistant",
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: primaryNavy,
          ),
        ),
        const Spacer(),
        Icon(Icons.settings_outlined, color: primaryNavy, size: 24.sp),
      ],
    );
  }

  Widget _buildTitleSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Integrations & Settings",
          style: TextStyle(
            fontSize: 28.sp,
            fontWeight: FontWeight.w800,
            color: primaryNavy,
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          "Manage your connected accounts, notification preferences, and profile details to tailor the assistant to your workflow.",
          style: TextStyle(fontSize: 15.sp, color: textGrey, height: 1.5),
        ),
      ],
    );
  }

  Widget _buildIntegrationCard({
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required String title,
    required String description,
    required bool isActive,
    required ValueChanged<bool> onToggle,
  }) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(icon, color: iconColor, size: 24.sp),
              ),
              Transform.scale(
                scale: 0.9, // Adjust standard iOS switch slightly if needed based on screen density
                child: CupertinoSwitch(
                  value: isActive,
                  onChanged: onToggle,
                  activeColor: activeGreen,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: primaryNavy,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            description,
            style: TextStyle(fontSize: 13.sp, color: textGrey, height: 1.4),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Icon(Icons.check_circle_outline, color: activeGreen, size: 14.sp),
              SizedBox(width: 6.w),
              Text(
                "Active & Syncing",
                style: TextStyle(
                  fontSize: 12.sp,
                  color: activeGreen,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildConnectNewServiceButton() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 24.h),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade300, width: 1.5.w),
      ),
      child: Column(
        children: [
          Icon(Icons.add_circle_outline, color: primaryNavy, size: 28.sp),
          SizedBox(height: 8.h),
          Text(
            "Connect New Service",
            style: TextStyle(
              color: primaryNavy,
              fontWeight: FontWeight.bold,
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGeneralSettingsBox() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: borderLight),
      ),
      child: Column(
        children: [
          // Notifications Section
          Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.notifications_none, color: textGrey, size: 20.sp),
                    SizedBox(width: 12.w),
                    Text(
                      "Notifications",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: primaryNavy,
                        fontSize: 15.sp,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      "Edit",
                      style: TextStyle(
                        color: primaryNavy,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                _buildCheckboxRow(
                  "Daily Briefing",
                  isDailyBriefing,
                      (val) => setState(() => isDailyBriefing = val!),
                ),
                SizedBox(height: 12.h),
                _buildCheckboxRow(
                  "Urgent Task Alerts",
                  isUrgentTask,
                      (val) => setState(() => isUrgentTask = val!),
                ),
                SizedBox(height: 12.h),
                _buildCheckboxRow(
                  "Weekly Summary",
                  isWeeklySummary,
                      (val) => setState(() => isWeeklySummary = val!),
                ),
              ],
            ),
          ),
          Divider(height: 1.h, color: borderLight),

          // Profile Options Section
          Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.person_outline, color: textGrey, size: 20.sp),
                    SizedBox(width: 12.w),
                    Text(
                      "Profile Options",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: primaryNavy,
                        fontSize: 15.sp,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                _buildDropdownField("Primary Language", "English (US)"),
                SizedBox(height: 16.h),
                _buildDropdownField("Timezone", "Pacific Time (PT)"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckboxRow(
      String title,
      bool value,
      ValueChanged<bool?> onChanged,
      ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(color: textGrey, fontSize: 14.sp)),
        SizedBox(
          height: 24.w,
          width: 24.w,
          child: Checkbox(
            value: value,
            onChanged: onChanged,
            activeColor: primaryNavy,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.r),
            ),
            side: BorderSide(color: borderLight, width: 1.5.w),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 12.sp, color: textGrey)),
        SizedBox(height: 6.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: borderLight),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(value, style: TextStyle(color: primaryNavy, fontSize: 14.sp)),
              Icon(Icons.keyboard_arrow_down, color: textGrey, size: 20.sp),
            ],
          ),
        ),
      ],
    );
  }
}