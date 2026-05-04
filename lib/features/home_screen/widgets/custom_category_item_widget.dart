import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/styles/app_colors.dart';
import 'package:news_app/core/styles/app_text_styles.dart';

class CustomCategoryItemWidget extends StatelessWidget {
  final String categoryName;
  final Function()? onTap;
  const CustomCategoryItemWidget({super.key, required this.categoryName, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 12.w),
      child: InkWell(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: AppColors.brandColor,
            borderRadius: BorderRadius.circular(56.r),
            border: Border.all(color: const Color(0xFFE8ECF4), width: 1.w),
          ),
          child: Center(
            child: Text(
              categoryName,
              style: AppTextStyles.black14SemiBold,
            ),
          ),
        ),
      ),
    );
  }
}
