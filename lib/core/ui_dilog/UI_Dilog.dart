
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:secu/core/Colors_Manager/Colors_Manager.dart';

class UiDilogs{

  static void ShowDilog(BuildContext context, bool isDismisable)
  {
    showDialog(
      barrierDismissible:isDismisable,
      context: context, builder: (context)=>PopScope(
      canPop:isDismisable ,
      child: CupertinoAlertDialog(content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(child: CircularProgressIndicator(color: ColorsManager.green,),),
        ],),),
    ),);
  }
  static void hideDilog(BuildContext context){
    Navigator.pop(context);
  }
  static void showToastMessage(String Message, Color BgColor){
    Fluttertoast.showToast(
        msg: Message,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 2,
        backgroundColor: BgColor,
        textColor: Colors.white,
        fontSize: 16.0
    );
  }
}