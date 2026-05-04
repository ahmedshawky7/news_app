import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/styles/app_colors.dart';

class PrimaryOutlinedButtonWidget extends StatelessWidget {
  final String? buttonText;
  final Color? bordersColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final double? fontSize;
  final double? borderRadius;
  final void Function()? onPressed;
  const PrimaryOutlinedButtonWidget({
    super.key,
    this.buttonText,
    this.bordersColor,
    this.textColor,
    this.width,
    this.height,
    this.borderRadius,
    this.onPressed,
    this.fontSize,
  });
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(
          width: 1,
          color:bordersColor?? AppColors.brandColor,
        ),
        fixedSize: Size(width ?? 331.w, height ?? 56.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 56.r),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        buttonText ?? '',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: textColor ??AppColors.backColor,
          fontSize: fontSize ?? 16.sp,
        ),
      ),
    );
  }
}
