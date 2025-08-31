import '../../models/tesla_model.dart';

abstract class TeslaState{}

class TeslaInitialState extends TeslaState{}

class TeslaLoadingState extends TeslaState{}

class TeslaSuccessState extends TeslaState{
  List<TeslaArticleModel>allTeslaNews;
  TeslaSuccessState({required this.allTeslaNews});
}

class TeslaErrorState extends TeslaState{
  String msg;
  TeslaErrorState({required this.msg});
}
