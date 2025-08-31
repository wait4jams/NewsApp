import '../../models/entertainment_model.dart';

abstract class EntertainmentState {}

class EntertainmentInitialState extends EntertainmentState {}

class EntertainmentLoadingState extends EntertainmentState {}

class EntertainmentLoadedState extends EntertainmentState {
  List<EntertainmentArticleModel> entertainmentArticles;

  EntertainmentLoadedState({required this.entertainmentArticles});
}

class EntertainmentErrorState extends EntertainmentState {
  String message;

  EntertainmentErrorState({required this.message});
}