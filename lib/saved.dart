import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hireup/homepage.dart';

class SavedJobsScreen extends StatefulWidget {
  const SavedJobsScreen({super.key});

  @override
  State<SavedJobsScreen> createState() => _SavedJobsScreenState();
}

class _SavedJobsScreenState extends State<SavedJobsScreen> {
  // دالة الحذف وإظهار رسالة تأكيد متوافقة مع الثيم
  void _removeFromSaved(int index, bool isDark) {
    setState(() {
      savedJobs.removeAt(index);
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          'Removed from Saved',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        duration: const Duration(milliseconds: 1200),
        behavior: SnackBarBehavior.floating,
        // تغيير لون الخلفية بناءً على الثيم عشان يظهر بوضوح
        backgroundColor: isDark
            ? const Color(0xFF333333)
            : const Color(0xFF1A1D3D),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // تعريف متغيرات الألوان للدارك مود
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF121212) : const Color(0xFFF9F9F9);
    final cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF1A1D3D);

    return ScreenUtilInit(
      designSize: const Size(440, 956),
      minTextAdapt: true,
      builder: (context, child) => Scaffold(
        backgroundColor: bgColor, // استخدام لون الخلفية المتغير
        appBar: AppBar(
          backgroundColor: cardColor, // لون الـ AppBar يتبع الكروت
          elevation: 0.5,
          centerTitle: false,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              color: textColor, // لون السهم يتغير مع الثيم
              size: 20.w,
            ),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Homepage()),
              );
            },
          ),
          title: Text(
            'Save Page',
            style: TextStyle(
              color: textColor, // لون النص الأساسي
              fontWeight: FontWeight.bold,
              fontSize: 22.sp,
            ),
          ),
        ),
        body: savedJobs.isEmpty
            ? _buildEmptyState(textColor)
            : ListView.builder(
                padding: EdgeInsets.all(20.w),
                itemCount: savedJobs.length,
                itemBuilder: (context, index) {
                  final job = savedJobs[index];
                  return _buildSavedJobCard(
                    job,
                    index,
                    cardColor,
                    textColor,
                    isDark,
                  );
                },
              ),
      ),
    );
  }

  Widget _buildSavedJobCard(
    Map<String, dynamic> job,
    int index,
    Color cardColor,
    Color textColor,
    bool isDark,
  ) {
    return Container(
      margin: EdgeInsets.only(bottom: 15.h),
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: cardColor, // لون الكارت يتغير حسب الثيم
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.02),
            blurRadius: 10.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 55.h,
            width: 55.w,
            decoration: BoxDecoration(
              color: job['color'].withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(job['logo'], color: job['color'], size: 28.r),
          ),
          SizedBox(width: 15.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  job['role'],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                    color: textColor, // لون المسمى الوظيفي
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  job['company'],
                  style: TextStyle(color: Colors.grey, fontSize: 13.sp),
                ),
                SizedBox(height: 6.h),
                Text(
                  job['location'],
                  style: TextStyle(
                    color: const Color(0xFF5E8D5E),
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.bookmark, color: Colors.yellow, size: 28.r),
            onPressed: () => _removeFromSaved(index, isDark),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(Color textColor) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.bookmark_border_rounded,
            size: 80.r,
            color: Colors.grey.shade300,
          ),
          SizedBox(height: 20.h),
          Text(
            'Your list is empty',
            style: TextStyle(
              color: textColor, // لون النص يتغير حسب الثيم
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Saved jobs will appear here.',
            style: TextStyle(color: Colors.grey, fontSize: 14.sp),
          ),
        ],
      ),
    );
  }
}
