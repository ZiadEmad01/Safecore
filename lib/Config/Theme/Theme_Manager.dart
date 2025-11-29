import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:secu/core/Colors_Manager/Colors_Manager.dart';

class ThemeManager{
  static ThemeData Light= ThemeData(

    scaffoldBackgroundColor: ColorsManager.white,
    appBarTheme: AppBarTheme(centerTitle: true
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: ColorsManager.green,
      selectedItemColor: ColorsManager.white,
      unselectedItemColor: ColorsManager.white,
    ),
    inputDecorationTheme:InputDecorationTheme(
      labelStyle: TextStyle(
        color: ColorsManager.gray,
      ),
      hintStyle: TextStyle(
        color: ColorsManager.gray,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: ColorsManager.gray,width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: ColorsManager.green,width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: Colors.red,width:1),
      ),
      prefixIconColor: ColorsManager.gray,
      suffixIconColor: ColorsManager.gray,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
            padding: REdgeInsets.symmetric(vertical: 15),
            backgroundColor: ColorsManager.green,
            foregroundColor: ColorsManager.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14.r),
            )
        )
    ),
  );
  static ThemeData Dark= ThemeData();
}