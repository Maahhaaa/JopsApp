import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Styles {
  static TextStyle poppins24Bold = GoogleFonts.poppins(
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
    color: Appcolors.primaryColor,
  );
  static TextStyle poppins16Regular = GoogleFonts.poppins(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
  );
  static TextStyle poppins16medium = GoogleFonts.poppins(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
  );
  static TextStyle poppins14semibold = GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
  );
  static TextStyle poppins14medium = GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
  );
}
