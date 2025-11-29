import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:secu/core/ui_dilog/UI_Dilog.dart';
import '../../core/Colors_Manager/Colors_Manager.dart';

class ScanScreen extends StatefulWidget {
  final VoidCallback? onScanCompleted;

  const ScanScreen({super.key, this.onScanCompleted});

  @override
  State<ScanScreen> createState() => ScanScreenState();
}

class ScanScreenState extends State<ScanScreen> {
  String? selectedFileName;
  static String? lastScannedFile;
  static bool? lastScanSafety;

  Future<void> selectFile() async {
    final result = await FilePicker.platform.pickFiles();

    if (result != null && result.files.isNotEmpty) {
      final fileName = result.files.first.name;

      setState(() {
        selectedFileName = fileName;
      });

      showLoadingAnimation();
      await Future.delayed(const Duration(seconds: 5));
      bool isSafe = await scanFile(fileName);

      Navigator.of(context).pop();
      ScanScreenState.lastScannedFile = fileName;
      ScanScreenState.lastScanSafety = isSafe;

      widget.onScanCompleted?.call();
    }
  }

  Future<bool> scanFile(String file) async {
    return file.length % 2 == 0;
  }

  void showLoadingAnimation() {
    UiDilogs.ShowDilog(context, false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: ColorsManager.white,
        elevation: 0,
        title: const Text(
          "Scan",
          style: TextStyle(
            color: ColorsManager.green,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.insert_drive_file_outlined,
              color: ColorsManager.green,
              size: 140.r,
            ),

            SizedBox(height: 20.h),

            GestureDetector(
              onTap: selectFile,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 30.w),
                decoration: BoxDecoration(
                  color: ColorsManager.green,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.lock_outline, color: Colors.white),
                    SizedBox(width: 8.w),
                    Text(
                      "Select File",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 25.h),

            if (selectedFileName != null) ...[
              Text(
                "Selected:",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8.h),
              Text(selectedFileName!, style: TextStyle(fontSize: 14.sp)),
            ],
          ],
        ),
      ),
    );
  }
}
