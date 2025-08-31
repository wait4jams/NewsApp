import '../../models/health_model.dart';

abstract class HealthState {}

class HealthInitialState extends HealthState {}

class HealthLoadingState extends HealthState {}

class HealthLoadedState extends HealthState {
  List<HealthArticleModel> healthArticles;
  HealthLoadedState({required this.healthArticles});
}
class HealthErrorState extends HealthState {
  String message;
  HealthErrorState({required this.message});
}