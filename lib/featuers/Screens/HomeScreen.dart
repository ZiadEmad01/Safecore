import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:secu/core/Colors_Manager/Colors_Manager.dart';
import 'package:secu/core/Route_Manager/Route_Manager.dart';
import 'package:secu/featuers/Screens/ScanScreen.dart';

import '../../core/Image_Manager/Image_Manager.dart';

class Homescreen extends StatelessWidget {
   Homescreen({super.key, this.gotoScan});
   final VoidCallback? gotoScan;
  bool safe=ScanScreenState.lastScanSafety?? true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(
      leading:  Icon(Icons.shield_outlined,color: ColorsManager.white,size: 30,),
      backgroundColor: ColorsManager.green,
        title: Text("SafeCore",style:GoogleFonts.inter(fontSize: 24,fontWeight: FontWeight.bold,color: ColorsManager.white),),
      actions: [
        Icon(Icons.language_outlined,color: ColorsManager.white,size: 25,),
        SizedBox(width: 10.w,),
      ],
    ),
    body: SingleChildScrollView(
      child: SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          SizedBox(height: 120.h),

          Image.asset(
            ImageManager.logo,
            height: 140.h,
          ),

          SizedBox(height: 20.h),

          Text(
            "Scan your file easily",
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
          ),

          SizedBox(height: 20.h),

          GestureDetector(
            onTap: () {
              gotoScan?.call();
            },
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 30.w),
              decoration: BoxDecoration(
                color: ColorsManager.green,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                "Start Scan",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),

          SizedBox(height: 30.h),

          Text(
            "Last Scan:",
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 8.h),

          Text(ScanScreenState.lastScannedFile.toString()),

          Text(safe?"Safe":"UnSafe"),
        ],
      ),
    ),
    ),
    );
  }
}
