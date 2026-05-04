import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/routing/app_routes.dart';
import 'package:news_app/core/styles/app_text_styles.dart';
import 'package:news_app/core/widgets/spacing_widgets.dart';
import 'package:news_app/features/home_screen/cubit/home_cubit.dart';
import 'package:news_app/features/home_screen/cubit/home_states.dart';
import 'package:news_app/features/home_screen/models/top_head_lines_model.dart';
import 'package:news_app/features/home_screen/widgets/article_card_widget.dart';
import 'package:news_app/features/home_screen/widgets/custom_category_item_widget.dart';
import 'package:news_app/features/home_screen/widgets/search_text_field_widget.dart';
import 'package:news_app/features/home_screen/widgets/top_headline_item_widget.dart';
import '../../core/widgets/language_toggle_button.dart';
import '../../core/widgets/shimmer_loading.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late StreamSubscription<List<ConnectivityResult>> _connectionListener;
  bool _hasFetched = false;
  String? currentLang;

  @override
  void initState() {
    super.initState();

    // ✅ إصلاح: بنتحقق من الـ connectivity الحالي فوراً في initState
    // عشان لو الموبايل متوصل من الأول، الـ listener مش هيتفعل
    Connectivity().checkConnectivity().then((results) {
      if (!_hasFetched &&
          results.any((r) => r != ConnectivityResult.none)) {
        _hasFetched = true;
        _fetchData();
      }
    });

    // ✅ الـ listener للتغيير اللي بيحصل بعدين (لو انقطع وعاد)
    _connectionListener =
        Connectivity().onConnectivityChanged.listen((results) {
          if (!_hasFetched &&
              results.any((r) => r != ConnectivityResult.none)) {
            _hasFetched = true;
            _fetchData();
          }
        });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final newLang = context.locale.languageCode;
    if (currentLang != newLang) {
      currentLang = newLang;
      // ✅ بيعمل fetch لما اللغة تتغير
      context.read<HomeCubit>().getTopHeadlines(newLang);
    }
  }

  void _fetchData() {
    final lang = context.locale.languageCode;
    context.read<HomeCubit>().getTopHeadlines(lang);
  }

  @override
  void dispose() {
    _connectionListener.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 120.h,
        backgroundColor: const Color(0xFFE9EEFA),
        title: Text('explore'.tr(), style: AppTextStyles.titleStyles),
        actions: const [
          SearchTextFieldWidget(),
          LanguageToggleButton(),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () {
          final lang = context.locale.languageCode;
          return context.read<HomeCubit>().getTopHeadlines(lang);
        },
        child: BlocConsumer<HomeCubit, HomeStates>(
          listener: (context, state) {
            if (state is ErrorTopHeadlinesState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage)),
              );
            }
          },
          builder: (context, state) {
            if (state is LoadingTopHeadlinesState ||
                state is HomeInitialState) {
              // ✅ إصلاح: HomeInitialState بيعرض shimmer بدل spinner صغير
              return ListView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                children: [
                  const ShimmerTopHeadline(),
                  const SizedBox(height: 24),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 6,
                    itemBuilder: (_, __) => const ShimmerArticleCard(),
                    separatorBuilder: (_, __) => const Divider(),
                  ),
                ],
              );
            }

            if (state is ErrorTopHeadlinesState) {
              return _buildErrorWidget(state.errorMessage);
            }

            if (state is SuccessTopHeadlinesState) {
              return _buildContent(state.topHeadlinesModel);
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildErrorWidget(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.wifi_off, size: 60, color: Colors.grey),
          const SizedBox(height: 16),
          Text(message),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: _fetchData,
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(ArticlesModel model) {
    if (model.articles == null || model.articles!.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.article_outlined, size: 60, color: Colors.grey),
            const SizedBox(height: 16),
            Text('no_articles'.tr()),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _fetchData,
              child: Text('retry'.tr()),
            ),
          ],
        ),
      );
    }

    final articles = model.articles!;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        HeightSpace(16),
        _buildCategories(),
        HeightSpace(24),
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 32.w),
          child: TopHeadlineItemWidget(article: articles[0]),
        ),
        const Divider(),
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 10.w),
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: articles.length - 1,
            itemBuilder: (context, index) {
              return ArticleCardWidget(article: articles[index + 1]);
            },
            separatorBuilder: (_, __) => const Divider(),
          ),
        ),
      ],
    );
  }

  Widget _buildCategories() {
    return Padding(
      padding: EdgeInsetsDirectional.only(start: 32.w),
      child: SizedBox(
        height: 40.h,
        child: ListView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          children: [
            WidthSpace(12),
            _buildCategoryItem('travel'),
            _buildCategoryItem('technology'),
            _buildCategoryItem('business'),
            _buildCategoryItem('entertainment'),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryItem(String key) {
    return CustomCategoryItemWidget(
      categoryName: tr(key),
      onTap: () {
        GoRouter.of(context).pushNamed(
          AppRoutes.searchResultScreen,
          extra: key,
        );
      },
    );
  }
}