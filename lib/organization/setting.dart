import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Notificationspage extends StatefulWidget {
  const Notificationspage({super.key});

  @override
  State<Notificationspage> createState() => _NotificationspageState();
}

class _NotificationspageState extends State<Notificationspage> {
  final Color navyColor = const Color(0xFF005461);
  final Color darkGreen = const Color(0xFF0C7779);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFFF8FAF9,
      ), // خلفية أفتح شوية عشان تبرز الكروت
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Notifications',
          style: TextStyle(
            color: navyColor,
            fontWeight: FontWeight.w900,
            fontSize: 22.sp,
            letterSpacing: 1,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.done_all_rounded, color: darkGreen, size: 24.sp),
          ),
        ],
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildTimelineHeader('Today'),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) =>
                  _buildAdvancedNotificationCard(index, isNew: true),
              childCount: 3,
            ),
          ),
          _buildTimelineHeader('Yesterday'),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) =>
                  _buildAdvancedNotificationCard(index + 3, isNew: false),
              childCount: 5,
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 30.h)),
        ],
      ),
    );
  }

  Widget _buildTimelineHeader(String title) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.fromLTRB(25.w, 20.h, 25.w, 10.h),
        child: Row(
          children: [
            Text(
              title,
              style: TextStyle(
                color: navyColor.withOpacity(0.5),
                fontWeight: FontWeight.bold,
                fontSize: 14.sp,
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(child: Divider(color: Colors.grey.shade200, thickness: 1)),
          ],
        ),
      ),
    );
  }

  Widget _buildAdvancedNotificationCard(int index, {required bool isNew}) {
    return Dismissible(
      key: Key(index.toString()),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 20.w),
        decoration: BoxDecoration(
          color: Colors.redAccent,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: const Icon(Icons.delete_sweep_rounded, color: Colors.white),
      ),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
        padding: EdgeInsets.all(18.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Icon مع تأثير التدرج
            Container(
              height: 50.h,
              width: 50.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isNew
                      ? [navyColor, darkGreen]
                      : [Colors.grey.shade300, Colors.grey.shade400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
                boxShadow: isNew
                    ? [
                        BoxShadow(
                          color: darkGreen.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [],
              ),
              child: Icon(_getIcon(index), color: Colors.white, size: 22.sp),
            ),
            SizedBox(width: 15.w),
            // 2. المحتوى النصي
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _getTitle(index),
                        style: TextStyle(
                          color: navyColor,
                          fontWeight: FontWeight.w800,
                          fontSize: 15.sp,
                        ),
                      ),
                      if (isNew)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: darkGreen.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Text(
                            'NEW',
                            style: TextStyle(
                              color: darkGreen,
                              fontSize: 9.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    _getSubtitle(index),
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 12.sp,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    '10:30 AM',
                    style: TextStyle(
                      color: Colors.grey.shade400,
                      fontSize: 10.sp,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Data Helpers
  IconData _getIcon(int i) {
    if (i % 3 == 0) return Icons.auto_awesome_rounded;
    if (i % 3 == 1) return Icons.person_add_rounded;
    return Icons.notifications_active_rounded;
  }

  String _getTitle(int i) {
    if (i % 3 == 0) return 'AI Analysis Ready';
    if (i % 3 == 1) return 'Candidate Applied';
    return 'System Update';
  }

  String _getSubtitle(int i) {
    if (i % 3 == 0)
      return 'Your CV Classifications for "Flutter Developer" is done.';
    if (i % 3 == 1)
      return 'Maha Ahmed just applied for the Senior Developer role.';
    return 'New features have been added to your dashboard.';
  }
}
