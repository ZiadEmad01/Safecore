import 'package:flutter/material.dart';

class ScanController extends ChangeNotifier {
  String? fileName;
  bool? isSafe;

  void setScanResult(String name, bool safe) {
    fileName = name;
    isSafe = safe;
    notifyListeners();
  }
}
