import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
      final filePath = result.files.first.path!; // <— مهم للفحص الحقيقي

      setState(() {
        selectedFileName = fileName;
      });

      showLoadingAnimation();
      await Future.delayed(const Duration(seconds: 5));
      bool isSafe = await scanFile(filePath);

      Navigator.of(context).pop();

      ScanScreenState.lastScannedFile = fileName;
      ScanScreenState.lastScanSafety = isSafe;

      widget.onScanCompleted?.call();
    }
  }
  Future<bool> scanFile(String path) async {
    const String apiKey = "81e3ae0d70b4be7169cd9b43abbc22a633f4ed2d62d8843bad0f4702af5f7f15";

    final file = File(path);
    final fileBytes = await file.readAsBytes();

    final uploadUrl = Uri.parse("https://www.virustotal.com/api/v3/files");

    final uploadReq = http.MultipartRequest("POST", uploadUrl)
      ..headers["x-apikey"] = apiKey
      ..files.add(http.MultipartFile.fromBytes(
        "file",
        fileBytes,
        filename: path.split('/').last,
      ));

    final uploadRes = await uploadReq.send();
    final uploadJson = jsonDecode(await uploadRes.stream.bytesToString());

    final analysisId = uploadJson["data"]["id"];
    final analysisUrl =
    Uri.parse("https://www.virustotal.com/api/v3/analyses/$analysisId");

    await Future.delayed(const Duration(seconds: 6));

    final resultRes = await http.get(
      analysisUrl,
      headers: {"x-apikey": apiKey},
    );

    final resultJson = jsonDecode(resultRes.body);

    final stats = resultJson["data"]["attributes"]["stats"];

    final malicious = stats["malicious"];
    final suspicious = stats["suspicious"];

    return (malicious == 0 && suspicious == 0);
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
