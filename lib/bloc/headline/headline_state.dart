import '../../models/top_headline_model.dart';

abstract class HeadlineState {}

class HeadlineInitialState extends HeadlineState {}

class HeadlineLoadingState extends HeadlineState {}

class HeadlineLoadedState extends HeadlineState {
  List<HeadlineArticleModel> headlineArticles;
  HeadlineLoadedState({required this.headlineArticles});
}
class HeadlineErrorState extends HeadlineState {
  String message;
  HeadlineErrorState({required this.message});
}