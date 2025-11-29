import 'package:flutter/cupertino.dart';
import 'package:secu/Auth/forgetpassword.dart';
import 'package:secu/Auth/login.dart';
import 'package:secu/Auth/register.dart';
import 'package:secu/core/Route_Manager/Route_Manager.dart';
import 'package:secu/featuers/Main_Layout/Main_Layout.dart';
import 'package:secu/featuers/Screens/HomeScreen.dart';
import 'package:secu/featuers/Screens/ResultsScreen.dart';
import 'package:secu/featuers/Screens/ScanScreen.dart';
import 'package:secu/featuers/Screens/SettingScreen.dart';

class Routers{

  static Route? router(RouteSettings setting){
switch(setting.name){

  case RouteManager.home:{
    return CupertinoPageRoute(builder: (context)=>Homescreen());
  }
  case RouteManager.scan:{
    return CupertinoPageRoute(builder: (context)=>ScanScreen());
  }
  case RouteManager.result:{
    return CupertinoPageRoute(builder: (context)=>ResultScreen());
  }
  case RouteManager.setting:{
    return CupertinoPageRoute(builder: (context)=>SettingScreen());
  }
  case RouteManager.mainlayout:{
    return CupertinoPageRoute(builder: (context)=>MainLayout());
  }
  case RouteManager.login:{
    return CupertinoPageRoute(builder: (context)=>LoginScreen());
  }
  case RouteManager.register:{
    return CupertinoPageRoute(builder: (context)=>RegisterScreen());
  }
  case RouteManager.forgetpassword:{
    return CupertinoPageRoute(builder: (context)=>ForgetPasswordScreen());
  }

}


  }
}