import '../../models/business_model.dart';

abstract class BusinessState {}

class BusinessInitialState extends BusinessState {}

class BusinessLoadingState extends BusinessState {}

class BusinessLoadedState extends BusinessState {
  List<BusinessArticleModel> businessArticles;

  BusinessLoadedState({required this.businessArticles});
}

class BusinessErrorState extends BusinessState {
  String message;

  BusinessErrorState({required this.message});
}