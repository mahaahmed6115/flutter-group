import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hireup/jop_details/jopdetails.dart';
import 'package:hireup/message_screens/messagescreen.dart';
import 'package:hireup/profile_menu/ProfileMenu.dart';
import 'package:hireup/saved.dart';
import 'package:hireup/service/job_service.dart';
import 'Notifcations.dart';
import 'ai/ElevenLabsWebView.dart';
import 'model/job_model.dart';

List<Job> savedJobs = [];

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int _currentIndex = 0;

  void _toggleSaveJob(Job job) {
    setState(() {
      final index = savedJobs.indexWhere((j) => j.id == job.id);
      if (index != -1) {
        savedJobs.removeAt(index);
        _showStatusMessage('Removed from Saved');
      } else {
        savedJobs.add(job);
        _showStatusMessage('Added to Saved');
      }
    });
  }

  void _showStatusMessage(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(milliseconds: 800),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF1A1D3D),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor =
    isDark ? const Color(0xFF121212) : const Color(0xFFF9F9F9);
    final cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final primaryTextColor =
    isDark ? Colors.white : const Color(0xFF1A1D3D);

    final List<Widget> screens = [
      _buildHomeScreenContent(backgroundColor, cardColor, primaryTextColor),
      const MessagesScreen(),
      const SavedJobsScreen(),
      const NotificationsScreen(),
    ];

    return Scaffold(
      backgroundColor: backgroundColor,
      body: screens[_currentIndex],
      floatingActionButton: Container(
        width: 62.w,
        height: 62.w,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [
              Color(0xFF6E906E),
              Color(0xFF346234),
            ],
          ),
        ),
        child: IconButton(
          icon: const Icon(Icons.smart_toy_rounded, color: Colors.white),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ElevenLabsWebView()),
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF5E8D5E),
        unselectedItemColor: Colors.grey,
        backgroundColor: cardColor,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.mail_outline), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark_border), label: ''),
          BottomNavigationBarItem(
              icon: Icon(Icons.notifications_none_outlined), label: ''),
        ],
      ),
    );
  }

  Widget _buildHomeScreenContent(Color bg, Color card, Color text) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            _buildHeader(text),
            SizedBox(height: 25.h),
            _buildSearchRow(card),
            SizedBox(height: 30.h),
            _buildSectionHeader('Featured Jobs', text),
            SizedBox(height: 15.h),
            _buildFeaturedList(),
            SizedBox(height: 30.h),
            _buildSectionHeader('Popular Jobs', text),
            SizedBox(height: 15.h),
            _buildPopularJobs(card, text),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(Color textColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome to HireUP!',
                style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
            Text('Discover Jobs',
                style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: textColor)),
          ],
        ),
        GestureDetector(
          onTap: () =>
              showDialog(context: context, builder: (_) => const Profilemenu()),
          child: CircleAvatar(
            radius: 25.r,
            backgroundImage: const AssetImage('assets/images/Ellipse.png'),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchRow(Color cardColor) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.grey.withOpacity(0.2)),
            ),
            child: const TextField(
              decoration: InputDecoration(
                icon: Icon(Icons.search, color: Colors.grey),
                hintText: 'Search a job or position',
                border: InputBorder.none,
              ),
            ),
          ),
        ),
        SizedBox(width: 15.w),
        Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: Colors.grey.withOpacity(0.2)),
          ),
          child: const Icon(Icons.tune, color: Color(0xFF5E8D5E)),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, Color textColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: textColor)),
        Text('See all',
            style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
      ],
    );
  }

  /// ================= FEATURED JOBS =================
  Widget _buildFeaturedList() {
    return SizedBox(
      height: 200.h,
      child: FutureBuilder<List<Job>>(
        future: JobService.getFeaturedJobs(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final jobs = snapshot.data!;
          return ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: jobs.length,
            itemBuilder: (context, index) {
              final job = jobs[index];
              final isSaved = savedJobs.any((saved) => saved.id == job.id);

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          JobDetailsScreen(jobId: job.id),
                    ),
                  );
                },
                child: Container(
                  width: 280.w,
                  margin: EdgeInsets.only(right: 15.w),
                  padding: EdgeInsets.all(20.w),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6C896C),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top row: logo + title + save
                      Row(
                        children: [
                          Image.network(
                            job.companyLogoUrl
                                .replaceFirst('localhost', '10.0.2.2'),
                            width: 40.w,
                            height: 40.h,
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  job.title,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16.sp,
                                  ),
                                ),
                                Text(
                                  job.companyName,
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.8),
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () => _toggleSaveJob(job),
                            child: Icon(
                              isSaved
                                  ? Icons.bookmark
                                  : Icons.bookmark_add_outlined,
                              color: isSaved ? Colors.yellow : Colors.white,
                              size: 26.sp,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      // Tags
                      Row(
                        children: job.tags.map((t) => _buildTag(t)).toList(),
                      ),
                      const Spacer(),
                      // Salary + Location
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            job.salaryDisplay,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp,
                            ),
                          ),
                          Text(
                            job.location,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12.sp,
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
        },
      ),
    );
  }

  Widget _buildTag(String label) {
    return Container(
      margin: EdgeInsets.only(right: 8.w),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        label,
        style: TextStyle(color: Colors.white, fontSize: 10.sp),
      ),
    );
  }

  /// ================= POPULAR JOBS =================
  Widget _buildPopularJobs(Color cardColor, Color textColor) {
    return FutureBuilder<List<Job>>(
      future: JobService.getPopularJobs(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const CircularProgressIndicator();
        }

        final jobs = snapshot.data!;
        return Column(
          children: jobs.map((job) {
            final isSaved = savedJobs.any((saved) => saved.id == job.id);

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => JobDetailsScreen(jobId: job.id),
                  ),
                );
              },
              child: Container(
                margin: EdgeInsets.only(bottom: 15.h),
                padding: EdgeInsets.all(15.w),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Row(
                  children: [
                    Image.network(
                      job.companyLogoUrl.replaceFirst('localhost', '10.0.2.2'),
                      width: 40.w,
                      height: 40.h,
                    ),
                    SizedBox(width: 15.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(job.title,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: textColor)),
                          Text(job.companyName,
                              style: const TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          job.salaryDisplay,
                          style: TextStyle(
                              fontWeight: FontWeight.bold, color: textColor),
                        ),
                        Text(
                          job.location,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    SizedBox(width: 10.w),
                    GestureDetector(
                      onTap: () => _toggleSaveJob(job),
                      child: Icon(
                        isSaved
                            ? Icons.bookmark
                            : Icons.bookmark_add_outlined,
                        color: isSaved ? Colors.yellow : Colors.grey,
                        size: 26.sp,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
