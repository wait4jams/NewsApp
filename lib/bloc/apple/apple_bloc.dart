import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/domain/constant.dart';
import 'package:news_app/helper/api_helper.dart';
import 'package:news_app/models/apple_model.dart';

import 'apple_event.dart';
import 'apple_state.dart';

class AppleBloc extends Bloc<AppleEvent, AppleState>{
  ApiHelper apiHelper;
  AppleBloc({required this.apiHelper}) : super(AppleInitialState()){
    on<FetchAppleNewsEvent>((event, emit)async{
      emit(AppleLoadingState());
      try{
        dynamic mData=await apiHelper.getApi(url: Urls.appleUrl);
        AppleNewsModel appleNewsModel=AppleNewsModel.fromJson(mData);
        emit(AppleSuccessState(allAppleNews: appleNewsModel.articles));
      }catch(e){
        emit(AppleErrorState(msg: e.toString()));
      }
    });
  }
}