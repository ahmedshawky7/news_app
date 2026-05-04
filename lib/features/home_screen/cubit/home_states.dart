import 'package:news_app/features/home_screen/models/top_head_lines_model.dart';

abstract class HomeStates {}

class HomeInitialState extends HomeStates {}

class LoadingTopHeadlinesState extends HomeStates {}

class SuccessTopHeadlinesState extends HomeStates {
  final ArticlesModel topHeadlinesModel;

  SuccessTopHeadlinesState(this.topHeadlinesModel);
}

class ErrorTopHeadlinesState extends HomeStates {
  final String errorMessage;

  ErrorTopHeadlinesState(this.errorMessage);
}
