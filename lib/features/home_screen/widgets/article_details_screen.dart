import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/styles/app_colors.dart';
import 'package:news_app/core/styles/app_text_styles.dart';
import 'package:news_app/core/utils/image_helper.dart';
import 'package:news_app/core/widgets/spacing_widgets.dart';
import 'package:news_app/features/home_screen/models/top_head_lines_model.dart';
import 'package:intl/intl.dart';

class ArticleDetailsScreen extends StatelessWidget {
  final Article article;
  const ArticleDetailsScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    // ✅ إصلاح: Hero tag فريد دايماً بيستخدم url عشان ما يتكررش
    final heroTag = 'article_${article.url ?? article.title ?? UniqueKey()}';

    return Scaffold(
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
            // ── الصورة ──
            SizedBox(
              width: double.infinity,
              height: 316.h,
              child: Hero(
                tag: heroTag,
                transitionOnUserGestures: true,
                child: CachedNetworkImage(
                  imageUrl: ImageHelper.safeImage(article.urlToImage),
                  fit: BoxFit.cover,
                  errorWidget: (context, url, error) => Container(
                    color: Colors.grey[300],
                    child:
                    const Icon(Icons.broken_image, color: Colors.red),
                  ),
                  placeholder: (context, url) => Container(
                    color: Colors.grey.shade200,
                    child: const Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // ── زرار الرجوع ──
            Positioned(
              top: 40,
              left: 16,
              child: SafeArea(
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => context.pop(),
                  ),
                ),
              ),
            ),

            // ── المحتوى ──
            // ✅ إصلاح: شيلنا الـ height الثابتة وخلينا الـ container يكبر طبيعي
            // عشان المحتوى الطويل ما يتقطعش
            Positioned(
              top: 250.h,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding:
                EdgeInsets.only(top: 24.h, left: 32.w, right: 32.w),
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24.r),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        article.title ?? '',
                        style: AppTextStyles.black14SemiBold.copyWith(
                          fontSize: 18.sp,
                        ),
                      ),
                      HeightSpace(8),
                      Text(
                        '${article.author ?? 'Unknown'} - '
                            '${article.publishedAt != null ? DateFormat('MMMM d, y').format(article.publishedAt!) : ''}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.gray14Regular.copyWith(
                          fontSize: 12.sp,
                        ),
                      ),
                      HeightSpace(12),
                      Text(
                        article.description ?? '',
                        style: AppTextStyles.gray14Regular.copyWith(
                          fontSize: 16.sp,
                        ),
                      ),
                      // ✅ padding في الأسفل عشان الـ text ما يلصقش بآخر الشاشة
                      HeightSpace(40),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}