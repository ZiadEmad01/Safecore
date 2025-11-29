import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:secu/Config/Theme/Theme_Manager.dart';
import 'package:secu/core/Route_Manager/Route_Manager.dart';
import 'package:secu/core/Routers/Routers.dart';
import 'package:secu/featuers/Scan_controlrs/Scan_control.dart';
import 'package:secu/featuers/Scan_controlrs/changtab_s&r.dart';

import 'Firebase/firebase_service.dart';
import 'Models/user_model.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  if(FirebaseAuth.instance.currentUser!=null)
  {
    UserModel.currentuser=await FirebaseService.getuserFromFirestore(FirebaseAuth.instance.currentUser!.uid);
  }
runApp(MultiProvider(
providers: [
  ChangeNotifierProvider(create: (_) => NavigationController()),
  ChangeNotifierProvider(create: (_) => ScanController()),
],
    child: Safecore()));
}
class Safecore extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(393, 841),
      splitScreenMode: true,
      minTextAdapt: true,
      builder: (context,_)=>MaterialApp(
        debugShowCheckedModeBanner: false,
          onGenerateRoute: Routers.router,
        initialRoute:FirebaseAuth.instance.currentUser==null? RouteManager.login:RouteManager.mainlayout ,
        theme: ThemeManager.Light,
        darkTheme: ThemeManager.Dark,
        themeMode: ThemeMode.system,
      ),
    );

  }
  
}