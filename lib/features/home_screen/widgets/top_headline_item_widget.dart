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
class TopHeadlineItemWidget extends StatelessWidget {
  final Article article;
  const TopHeadlineItemWidget({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        GoRouter.of(
          context,
        ).pushNamed(AppRoutes.articleDetailsScreen, extra: article);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: Hero(
              tag:
                  article.urlToImage ?? article.title ?? UniqueKey().toString(),
              transitionOnUserGestures: true,
              child: CachedNetworkImage(
                imageUrl: ImageHelper.safeImage(article.urlToImage),
                width: double.infinity,
                height: 206.h,
                fit: BoxFit.cover,
                errorWidget: (context, url, error) => Container(
                  height: 206.h,
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.broken_image),
                ),
              ),
            ),
          ),
          HeightSpace(16),
          Text(
            article.title ?? '',
            style: AppTextStyles.black14SemiBold.copyWith(fontSize: 18.sp),
            maxLines: 3,
          ),
          HeightSpace(16),
          Text(
            '${article.author ?? 'Unknown'} - ${article.publishedAt != null ? DateFormat('MMMM d, y').format(article.publishedAt!) : ''}',
            style: AppTextStyles.gray14Regular.copyWith(fontSize: 12.sp),
            maxLines: 1,
          ),
        ],
      ),
    );
  }
}
