import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/features/home_screen/models/top_head_lines_model.dart';
import 'package:news_app/features/home_screen/widgets/article_card_widget.dart';
import 'package:news_app/features/search_result_screen/services/search_result_services.dart';
import '../../core/widgets/language_toggle_button.dart';
import '../../core/widgets/shimmer_loading.dart';

class SearchResultScreen extends StatefulWidget {
  final String query;
  const SearchResultScreen({super.key, required this.query});

  @override
  State<SearchResultScreen> createState() => _SearchResultScreenState();
}

class _SearchResultScreenState extends State<SearchResultScreen> {
  // ✅ إصلاح: instance واحد بس بدل ما نعمل جديد كل مرة (كان memory leak)
  final _service = SearchResultServices();

  late Future<ArticlesModel> _future;
  String? currentLang;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final lang = context.locale.languageCode;
    if (currentLang != lang) {
      currentLang = lang;
      _future = _service.searchItemByName(widget.query, lang);
    }
  }

  Future<void> _refresh() async {
    final lang = context.locale.languageCode;
    setState(() {
      _future = _service.searchItemByName(widget.query, lang);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.query),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: const [
          LanguageToggleButton(),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: FutureBuilder<ArticlesModel>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: 8,
                itemBuilder: (_, __) => const ShimmerArticleCard(),
                separatorBuilder: (_, __) => const Divider(),
              );
            }

            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline,
                        size: 60, color: Colors.red),
                    const SizedBox(height: 16),
                    Text('something_went_wrong'.tr()),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: _refresh,
                      icon: const Icon(Icons.refresh),
                      label: Text('retry'.tr()),
                    ),
                  ],
                ),
              );
            }

            final articles = snapshot.data?.articles ?? [];

            if (articles.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.search_off, size: 70, color: Colors.grey),
                    const SizedBox(height: 16),
                    Text('no_results'.tr()),
                  ],
                ),
              );
            }

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: ListView.separated(
                itemCount: articles.length,
                itemBuilder: (context, index) {
                  return ArticleCardWidget(article: articles[index]);
                },
                separatorBuilder: (_, __) => const Divider(height: 1),
              ),
            );
          },
        ),
      ),
    );
  }
}