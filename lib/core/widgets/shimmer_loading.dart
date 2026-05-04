import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerArticleCard extends StatelessWidget {
  const ShimmerArticleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Padding(
        padding: EdgeInsets.only(bottom: 24.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text Side
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 18.h,
                    width: double.infinity,
                    color: Colors.white,
                  ),
                  SizedBox(height: 8.h),
                  Container(
                    height: 18.h,
                    width: 200.w,
                    color: Colors.white,
                  ),
                  SizedBox(height: 12.h),
                  Container(
                    height: 12.h,
                    width: 150.w,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            // Image Side
            Container(
              width: 112.w,
              height: 80.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ShimmerTopHeadline extends StatelessWidget {
  const ShimmerTopHeadline({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 206.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.r),
            ),
          ),
          SizedBox(height: 16.h),
          Container(height: 20.h, width: double.infinity, color: Colors.white),
          SizedBox(height: 8.h),
          Container(height: 20.h, width: 250.w, color: Colors.white),
          SizedBox(height: 16.h),
          Container(height: 12.h, width: 180.w, color: Colors.white),
        ],
      ),
    );
  }
}