import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/routing/app_routes.dart';
import 'package:news_app/core/styles/app_text_styles.dart';
import 'package:news_app/core/utils/image_helper.dart';
import 'package:news_app/core/widgets/spacing_widgets.dart';
import 'package:news_app/features/home_screen/models/top_head_lines_model.dart';
import 'package:intl/intl.dart';
class ArticleCardWidget extends StatelessWidget {
final Article article;
  const ArticleCardWidget({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 24.h),
      child: InkWell(
        onTap: (){
          GoRouter.of(context).pushNamed(
            AppRoutes.articleDetailsScreen,
            extra: article,
          );
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
        
            /// 🔹 النص
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.title ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.black14SemiBold.copyWith(
                      fontSize: 18.sp,
                    ),
                  ),
                  HeightSpace(12),
                  Text(
                    '${article.author} - ${article.publishedAt != null ? DateFormat('MMMM d, y').format(article.publishedAt!) : ''}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.gray14Regular.copyWith(
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ),
        
            SizedBox(width: 12.w),
        
            /// 🔹 الصورة
            if (article.urlToImage != null && article.urlToImage!.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Hero(
                  tag: 'article_${article.url ?? article.title ?? UniqueKey()}',
                  transitionOnUserGestures: true,
                  child: CachedNetworkImage(
                    width: 112.w,
                    height: 80.h,
                    fit: BoxFit.cover,
                    imageUrl: ImageHelper.safeImage(article.urlToImage),
                    placeholder: (context, url) =>
                        Container(
                          width: 112.w,
                          height: 80.h,
                          alignment: Alignment.center,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                    errorWidget: (context, url, error) =>
                        Container(
                          width: 112.w,
                          height: 80.h,
                          color: Colors.grey.shade300,
                          child: Icon(Icons.broken_image),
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