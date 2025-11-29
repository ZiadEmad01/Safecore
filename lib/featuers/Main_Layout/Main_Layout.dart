import 'package:flutter/material.dart';
import 'package:secu/featuers/Screens/HomeScreen.dart';
import 'package:secu/featuers/Screens/ResultsScreen.dart';
import 'package:secu/featuers/Screens/ScanScreen.dart';
import 'package:secu/featuers/Screens/SettingScreen.dart';

import '../../Models/Scan_Result.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int SelectedScreen = 0;
  String? scannedFileName;
  bool? scannedIsSafe;
  void changeTab(int index) {
    setState(() {
      SelectedScreen = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> Screens = [
      Homescreen(
        gotoScan: (){
          changeTab(1);
        },
      ),
      ScanScreen(
        onScanCompleted: () {

          scannedFileName = ScanScreenState.lastScannedFile;
          scannedIsSafe = ScanScreenState.lastScanSafety;

          changeTab(2);
        },
      ),

      ResultScreen(),
      SettingScreen(),
    ];
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: SelectedScreen,
        onTap: (index) {
          setState(() {
            SelectedScreen = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: SelectedScreen == 0
                ? Icon(Icons.home, size: 30)
                : Icon(Icons.home_outlined, size: 30),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: SelectedScreen == 1
                ? Icon(Icons.shield, size: 30)
                : Icon(Icons.shield_outlined, size: 30),
            label: "Scan",
          ),
          BottomNavigationBarItem(
            icon: SelectedScreen == 2
                ? Icon(Icons.assessment, size: 30)
                : Icon(Icons.assessment_outlined, size: 30),
            label: "Result",
          ),
          BottomNavigationBarItem(
            icon: SelectedScreen == 3
                ? Icon(Icons.settings, size: 30)
                : Icon(Icons.settings, size: 30),
            label: "Setting",
          ),
        ],
      ),
      body: Screens[SelectedScreen],
    );
  }
}
