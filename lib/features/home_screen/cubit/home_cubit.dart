import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/home_screen/cubit/home_states.dart';
import 'package:news_app/features/home_screen/repo/home_repo.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInitialState());

  final HomeRepo homeRepo = HomeRepo();

  Future<void> getTopHeadlines(String langCode) async {
    emit(LoadingTopHeadlinesState());

    try {
      log('=== Starting API call with lang: $langCode ===');

      final response = await homeRepo.getTopHeadlinesArticles(langCode);

      log('=== API Success: ${response.articles?.length ?? 0} articles loaded ===');

      emit(SuccessTopHeadlinesState(response));
    } on DioException catch (e) {
      log('Dio Error: ${e.message}');
      emit(ErrorTopHeadlinesState(_getErrorMessage(e)));
    } catch (e) {
      log('General Error: $e');
      emit(ErrorTopHeadlinesState('something_went_wrong'.tr()));
    }
  }

  String _getErrorMessage(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timeout';
      case DioExceptionType.connectionError:
        return 'No internet connection';
      default:
        return 'Network error';
    }
  }
}