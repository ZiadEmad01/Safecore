import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:secu/Models/user_model.dart';
import 'package:secu/core/Image_Manager/Image_Manager.dart';
import 'package:secu/core/Route_Manager/Route_Manager.dart';
import '../../core/Colors_Manager/Colors_Manager.dart';
import 'Custum_dropdown_items.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  Widget build(BuildContext context) {
    String itemSelect;
    return  Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: REdgeInsets.symmetric(vertical: 16, horizontal: 16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: ColorsManager.green,
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(36.r)),
            ),
            child: SafeArea(
              left: false,
              right: false,
              bottom: false,
              child: Row(
                children: [
                  SizedBox(height: 130,),
                  CircleAvatar(
                    radius: 35.r,
                    backgroundImage: AssetImage(ImageManager.logo), // حط الصورة هنا
                    backgroundColor: Colors.white,
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          UserModel.currentuser!.name,
                          style:GoogleFonts.inter(color: ColorsManager.white,fontSize: 20),
                        ),
                        Text(
                          UserModel.currentuser!.email,
                          style: GoogleFonts.inter(color: ColorsManager.white,fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 24.h),
          CustumDropdownItems(
            label: "Language",
            Selecteditems:"English",
            menuItems: ["English","عربي"
            ],
            onchange: (newLanguage){
      
            },
          ),
          SizedBox(height: 24.h),
          CustumDropdownItems(
            label: "Notfictions",
            Selecteditems: "on",
            menuItems: ["on", "off"],
            onchange: (newnotfiction){
            },
          ),
          Spacer(flex: 7),
          Container(
            margin: REdgeInsets.symmetric(horizontal: 16),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: REdgeInsets.symmetric(horizontal: 16, vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                backgroundColor: ColorsManager.green,
                side: BorderSide(color: ColorsManager.green, width: 1),
              ),
              onPressed: _Logout,
              child: Row(
                children: [
                  SizedBox(width: 16.w),
                  Icon(Icons.logout),
                  SizedBox(width: 8.w),
                  Text(
                    "Logout",
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Spacer(flex: 3),
        ],
      );
  }

  void _Logout() async{
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacementNamed(context, RouteManager.login);
  }
}
