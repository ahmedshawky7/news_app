import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:news_app/core/constants/constants.dart';
import 'package:news_app/core/networking/api_endpoints.dart';
import 'package:news_app/core/networking/dio_helper.dart';
import 'package:news_app/features/home_screen/models/top_head_lines_model.dart';

class HomeRepo {
  Future<ArticlesModel> getTopHeadlinesArticles(String lang) async {
    if (AppConstants.newsApiKey.isEmpty) {
      throw Exception('API Key is missing');
    }

    final Map<String, dynamic> queryParams = {
      'apiKey': AppConstants.newsApiKey,
      'pageSize': 20,
    };

    String endPoint = ApiEndpoints.topHeadlines;

    if (lang == 'ar') {
      endPoint = ApiEndpoints.everything;
      queryParams['q'] = 'مصر OR السعودية OR الإمارات OR فلسطين OR العالم';
      queryParams['language'] = 'ar';
      queryParams['sortBy'] = 'publishedAt';
    } else {
      // حل للإنجليزي - نستخدم everything بدل top-headlines عشان نضمن نتايج
      endPoint = ApiEndpoints.everything;
      queryParams['q'] = 'Egypt OR World OR Technology OR Business';
      queryParams['language'] = 'en';
      queryParams['sortBy'] = 'publishedAt';
    }

    final Response response = await DioHelper.getRequest(
      endPoint: endPoint,
      query: queryParams,
    );

    if (response.statusCode == 200) {
      final model = ArticlesModel.fromJson(response.data);
      log('=== API Success [$lang]: ${model.articles?.length ?? 0} articles loaded ===');
      return model;
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  }
}