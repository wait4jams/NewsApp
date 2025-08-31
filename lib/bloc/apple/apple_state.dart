import 'package:news_app/models/apple_model.dart';

abstract class AppleState{}

class AppleInitialState extends AppleState{}

class AppleLoadingState extends AppleState{}

class AppleSuccessState extends AppleState{
  List<AppleArticleModel>allAppleNews;
  AppleSuccessState({required this.allAppleNews});
}

class AppleErrorState extends AppleState{
  String msg;
  AppleErrorState({required this.msg});
}