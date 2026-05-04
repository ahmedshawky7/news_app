import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:news_app/core/constants/constants.dart';
import 'package:news_app/core/networking/api_endpoints.dart';
import 'package:news_app/core/networking/dio_helper.dart';
import 'package:news_app/features/home_screen/models/top_head_lines_model.dart';

class SearchResultServices {
  Future<ArticlesModel> searchItemByName(String query, String lang) async {
    log('🔍 Searching for: "$query" in language: $lang');

    try {
      final Response response = await DioHelper.getRequest(
        endPoint: ApiEndpoints.everything,
        query: {
          'apiKey': AppConstants.newsApiKey,
          'q': query,
          'language': lang,
          'sortBy': 'publishedAt',
          'pageSize': 20,
          'searchIn': 'title,description', // تحسين البحث
        },
      );

      if (response.statusCode == 200) {
        final model = ArticlesModel.fromJson(response.data);
        log('✅ Search Success: ${model.articles?.length ?? 0} results');
        return model;
      } else {
        throw Exception('Failed with status: ${response.statusCode}');
      }
    } catch (e) {
      log('❌ Search Error: $e');
      rethrow;
    }
  }
}