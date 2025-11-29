import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/Colors_Manager/Colors_Manager.dart';
class CustumDropdownItems extends StatefulWidget {
   CustumDropdownItems({super.key,required this.label,required this.Selecteditems,required this.menuItems, this.onchange});
final String label;
  final String Selecteditems;
  List<String>menuItems;
  final void Function(String?)?onchange;

  @override
  State<CustumDropdownItems> createState() => _CustumDropdownItemsState();
}

class _CustumDropdownItemsState extends State<CustumDropdownItems> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Text(
        widget.label,
        style: GoogleFonts.inter(color: ColorsManager.black,fontSize: 20),
      ),
      SizedBox(height: 16.h),
      Container(
      padding: REdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(14.r),
      border: Border.all(color: ColorsManager.green, width: 1),
      ),
      width: double.infinity,
      child: Row(
      children: [
      Text(
      widget.Selecteditems,
      style: GoogleFonts.inter(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: ColorsManager.green,
      ),
      ),
      Spacer(),
      DropdownButton(
      underline: Container(),
      items: widget.menuItems
          .map(
      (item) =>
      DropdownMenuItem(value: item, child: Text(item)),
      )
          .toList(),
      onChanged: widget.onchange
      ),
      ],
      ),
      ),
        ],
      ),
    );
  }
}
