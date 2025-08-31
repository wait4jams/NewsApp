import '../../models/science_model.dart';

abstract class ScienceState {}

class ScienceInitialState extends ScienceState {}

class ScienceLoadingState extends ScienceState {}

class ScienceLoadedState extends ScienceState {
  List<ScienceArticleModel> scienceArticles;
  ScienceLoadedState({required this.scienceArticles});
}
class ScienceErrorState extends ScienceState {
  String message;
  ScienceErrorState({required this.message});
}