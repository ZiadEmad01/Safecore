import 'package:flutter/material.dart';
import 'package:secu/core/Colors_Manager/Colors_Manager.dart';
import 'ScanScreen.dart';

class ResultScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final file = ScanScreenState.lastScannedFile;
    final safe = ScanScreenState.lastScanSafety;

    if (file == null) {
      return Center(child: Text("No Result Found Now",style:TextStyle(color: ColorsManager.green,fontSize: 20),));
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            safe == true ? Icons.check_circle : Icons.cancel,
            size: 120,
            color: safe == true ? Colors.green : Colors.red,
          ),
          SizedBox(height: 20),
          Text(
            file,
            style: TextStyle(fontSize: 18),
          )
        ],
      ),
    );
  }
}
