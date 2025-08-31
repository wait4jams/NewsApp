import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/bloc/tesla/tesla_event.dart';
import 'package:news_app/bloc/tesla/tesla_state.dart';

import '../../domain/constant.dart';
import '../../helper/api_helper.dart';
import '../../models/tesla_model.dart';

class TeslaBloc extends Bloc<TeslaEvent, TeslaState>{
  ApiHelper apiHelper;
  TeslaBloc({required this.apiHelper}) : super(TeslaInitialState()){
    on<FetchTeslaNewsEvent>((event, emit)async{
      emit(TeslaLoadingState());
      try{
        dynamic mData=await apiHelper.getApi(url: Urls.allNewsUrl);
        TeslaNewsModel teslaNewsModel=TeslaNewsModel.fromJson(mData);
        emit(TeslaSuccessState(allTeslaNews: teslaNewsModel.articles));
      }catch(e){
        emit(TeslaErrorState(msg: e.toString()));
      }
    });
  }
}