import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/styles/app_colors.dart';

class BackButtonWidget extends StatelessWidget {
  const BackButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 41.h,
      width: 41.w,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE8ECF4), width: 1.w),
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: IconButton(
        icon: Icon(CupertinoIcons.back, color: AppColors.whiteColor),
        onPressed: () {
          GoRouter.of(context).pop();
        },
      ),
    );
  }
}
