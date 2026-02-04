import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hireup/jop_details/success_screen.dart';
import '../service/job_service.dart'; // هنا الـ API service

class ApplyJobScreen extends StatefulWidget {
  final int jobId;

  const ApplyJobScreen({super.key, required this.jobId});

  @override
  State<ApplyJobScreen> createState() => _ApplyJobScreenState();
}

class _ApplyJobScreenState extends State<ApplyJobScreen> {
  late Future<Map<String, dynamic>> jobFuture;

  bool isProfileSelected = false;
  bool isResumeSelected = false;
  String? _uploadedResumeName;

  TextEditingController coverLetterController = TextEditingController();

  bool get isReadyToApply => isProfileSelected && isResumeSelected;

  @override
  void initState() {
    super.initState();
    jobFuture = JobService.getJobDetails(widget.jobId);
  }

  Future<void> _pickPDF() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null) {
      setState(() {
        _uploadedResumeName = result.files.single.name;
        isResumeSelected = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Selected: $_uploadedResumeName'),
          backgroundColor: const Color(0xFF5E8D5E),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF5E8D5E);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Apply',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: jobFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData) {
            return const Center(child: Text('No Data'));
          }

          final job = snapshot.data!;

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Job summary
                Container(
                  padding: EdgeInsets.all(14.w),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(15.r),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: job['companyLogo'] != null
                            ? Image.network(
                          job['companyLogo'],
                          width: 40,
                          height: 40,
                        )
                            : const Icon(Icons.business, size: 40),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(job['role'] ?? '',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16.sp)),
                            Text(job['companyName'] ?? '',
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 13)),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(job['salary'] ?? '',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                  color: primaryGreen)),
                          Text(job['location'] ?? '',
                              style: TextStyle(
                                  fontSize: 11.sp, color: Colors.grey)),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 25.h),

                // Profile selection
                const Text('Select a profile',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 12.h),
                GestureDetector(
                  onTap: () => setState(() => isProfileSelected = true),
                  child: Container(
                    width: 160.w,
                    padding: EdgeInsets.all(15.w),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                          color: isProfileSelected
                              ? Colors.blue
                              : Colors.grey.shade300,
                          width: 2),
                    ),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 35.r,
                              backgroundImage: const AssetImage(
                                  'assets/images/Ellipse.png'),
                            ),
                            if (isProfileSelected)
                              const Positioned(
                                right: 0,
                                top: 0,
                                child: CircleAvatar(
                                  radius: 10,
                                  backgroundColor: Colors.blue,
                                  child: Icon(Icons.check,
                                      size: 12, color: Colors.white),
                                ),
                              ),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        const Text('Haley Jessica',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15)),
                        const Text('UX Designer',
                            style: TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 25.h),

                // Resume selection
                const Text('Select a resume',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 12.h),
                GestureDetector(
                  onTap: _pickPDF,
                  child: Container(
                    padding: EdgeInsets.all(15.w),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                          color:
                          isResumeSelected ? Colors.blue : Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        Icon(isResumeSelected
                            ? Icons.check_circle
                            : Icons.radio_button_unchecked,
                            color: isResumeSelected ? Colors.blue : Colors.grey),
                        SizedBox(width: 12.w),
                        Text(_uploadedResumeName ?? 'Resume.pdf',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 14)),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 25.h),

                // Cover Letter
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 17,
                        fontWeight: FontWeight.bold),
                    children: [
                      TextSpan(text: 'Cover Letter '),
                      TextSpan(
                        text: '(Optional)',
                        style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.normal,
                            fontSize: 13),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12.h),
                Container(
                  height: 110.h,
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(15.r),
                      border: Border.all(color: Colors.grey.shade300)),
                  child: TextField(
                    controller: coverLetterController,
                    maxLines: null,
                    decoration: const InputDecoration(
                        hintText: 'Tell us why you are a good fit...',
                        border: InputBorder.none),
                  ),
                ),
                SizedBox(height: 30.h),

                // Apply Button
                SizedBox(
                  width: double.infinity,
                  height: 58.h,
                  child: ElevatedButton(
                    onPressed: isReadyToApply
                        ? () async {
                      // هنا ممكن تضيف API call للـ backend لرفع الملف
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SuccessScreen(
                            companyName: job['companyName'],
                            jobRole: job['role'],
                          ),
                        ),
                      );
                    }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isReadyToApply
                          ? primaryGreen
                          : Colors.grey[300],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                    ),
                    child: const Text('Apply Now',
                        style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                  ),
                ),
                SizedBox(height: 20.h),
              ],
            ),
          );
        },
      ),
    );
  }
}
