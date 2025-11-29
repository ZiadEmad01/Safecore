import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CustumTextField extends StatelessWidget {

  final String? label;
  final String? hint;
  final int lines;
  final Widget? prefix;
  final Widget? suffix;
  final bool isObscure;
  final String? Function(String?)? validator;
  final TextEditingController? controller;

  const CustumTextField({
    super.key,
    this.label,
    this.hint,
    this.lines = 1,
    this.prefix,
    this.suffix,
    this.isObscure = false,
    this.validator,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(horizontal: 14),
      child: TextFormField(
        maxLines: isObscure ? 1 : lines,
        controller: controller,
        validator: validator,
        obscureText: isObscure,
        style: GoogleFonts.poppins(
          fontSize: 14.sp,
          color: Colors.black,
        ),
        decoration: InputDecoration(
          prefixIcon: prefix,
          suffixIcon: suffix,
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }
}
