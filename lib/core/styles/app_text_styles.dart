import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/core/styles/app_colors.dart';

class AppTextStyles {
  static TextStyle titleStyles = GoogleFonts.inder(
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.backColor,
  );
  static TextStyle onBoardingDescriptionStyle = GoogleFonts.inder(
    fontSize: 14.sp,
    fontWeight: FontWeight.normal,
    color: AppColors.backColor,
  );
  static TextStyle white14SemiBold = GoogleFonts.inder(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.backColor,
  );
  static TextStyle black14SemiBold = GoogleFonts.inder(
    fontSize: 14.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.backColor,
  );
  static TextStyle gray14Regular = GoogleFonts.inder(
    fontSize: 14.sp,
    fontWeight: FontWeight.normal,
    color: Color(0xFF878787),
  );
}
