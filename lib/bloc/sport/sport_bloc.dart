import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/bloc/sport/sport_event.dart';
import 'package:news_app/bloc/sport/sport_state.dart';

import '../../domain/constant.dart';
import '../../helper/api_helper.dart';
import '../../models/sport_model.dart';

class SportBloc extends Bloc<SportEvent, SportState> {
  ApiHelper apiHelper;
  SportBloc({required this.apiHelper}) : super(SportInitialState()) {
    on<SportFetchEvent>((event, emit)async{
      emit(SportLoadingState());
      try {
        dynamic mData=await apiHelper.getApi(url: Urls.sportUrl);
        SportNewsModel sportNewsModel=SportNewsModel.fromJson(mData);
        emit(SportLoadedState(sportArticles: sportNewsModel.articles));
      } catch (e) {
        emit(SportErrorState(message: e.toString()));
      }
    });
  }
}