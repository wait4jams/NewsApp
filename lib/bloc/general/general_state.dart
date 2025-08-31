import '../../models/general_model.dart';

abstract class GeneralState {}

class GeneralInitialState extends GeneralState {}

class GeneralLoadingState extends GeneralState {}

class GeneralLoadedState extends GeneralState {
  List<GeneralArticleModel> generalArticles;
  GeneralLoadedState({required this.generalArticles});
}
class GeneralErrorState extends GeneralState {
  String message;
  GeneralErrorState({required this.message});
}