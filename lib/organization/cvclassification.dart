import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';

import 'package:hireup/organization/cvservice.dart';

class CVClassificationScreen extends StatefulWidget {
  const CVClassificationScreen({super.key});

  @override
  State<CVClassificationScreen> createState() => _CVClassificationScreenState();
}

class _CVClassificationScreenState extends State<CVClassificationScreen> {
  final Color navyColor = const Color(0xFF005461);
  final Color darkGreen = const Color(0xFF0C7779);
  bool _isLoading = false;
  String? _resultCategory;
  double? _confidence;

  Future<void> _pickAndUpload() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'docx'],
    );

    if (result != null) {
      setState(() => _isLoading = true);
      File file = File(result.files.single.path!);

      try {
        final service = CVClassificationService();
        final data = await service.uploadCV(file);

        setState(() {
          _resultCategory = data['category'];
          _confidence = data['confidence'];
          _isLoading = false;
        });
      } catch (e) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("حصلت مشكلة: $e")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "CV Intelligence",
          style: TextStyle(
            color: navyColor,
            fontWeight: FontWeight.w900,
            fontSize: 20.sp,
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25.w),
          child: Column(
            children: [
              SizedBox(height: 10.h),
              _buildTopIllustration(),
              SizedBox(height: 30.h),
              _buildUploadCard(),
              SizedBox(height: 25.h),
              if (_resultCategory != null) _buildResultSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopIllustration() {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: navyColor.withOpacity(0.03),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          Icon(Icons.psychology_outlined, color: darkGreen, size: 40.sp),
          SizedBox(width: 15.w),
          Expanded(
            child: Text(
              "Our AI uses deep learning to match candidates with the right roles.",
              style: TextStyle(
                color: navyColor.withOpacity(0.7),
                fontSize: 13.sp,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadCard() {
    return GestureDetector(
      onTap: _isLoading ? null : _pickAndUpload,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 40.h),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [navyColor, darkGreen],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(30.r),
          boxShadow: [
            BoxShadow(
              color: darkGreen.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: _isLoading
            ? Center(child: CircularProgressIndicator(color: Colors.white))
            : Column(
                children: [
                  Icon(
                    Icons.add_circle_outline,
                    color: Colors.white,
                    size: 50.sp,
                  ),
                  SizedBox(height: 15.h),
                  Text(
                    "Upload New CV",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Select PDF or Word File",
                    style: TextStyle(color: Colors.white70, fontSize: 12.sp),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildResultSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Latest Analysis",
          style: TextStyle(
            color: navyColor,
            fontWeight: FontWeight.bold,
            fontSize: 16.sp,
          ),
        ),
        SizedBox(height: 15.h),
        Container(
          padding: EdgeInsets.all(20.r),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25.r),
            border: Border.all(color: Colors.grey.withOpacity(0.1)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  backgroundColor: darkGreen.withOpacity(0.1),
                  child: Icon(Icons.category, color: darkGreen),
                ),
                title: Text(
                  "Detected Category",
                  style: TextStyle(color: Colors.grey, fontSize: 12.sp),
                ),
                subtitle: Text(
                  _resultCategory!,
                  style: TextStyle(
                    color: navyColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 18.sp,
                  ),
                ),
              ),
              Divider(height: 30.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Matching Accuracy",
                    style: TextStyle(color: Colors.grey, fontSize: 12.sp),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(
                      "${(_confidence! * 100).toStringAsFixed(1)}%",
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: LinearProgressIndicator(
                  value: _confidence,
                  backgroundColor: Colors.grey[100],
                  color: darkGreen,
                  minHeight: 10.h,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
