import '../../models/sport_model.dart';


abstract class SportState {}

class SportInitialState extends SportState {}

class SportLoadingState extends SportState {}

class SportLoadedState extends SportState {
  List<SportArticleModel> sportArticles;
  SportLoadedState({required this.sportArticles});
}
class SportErrorState extends SportState {
  String message;
  SportErrorState({required this.message});
}