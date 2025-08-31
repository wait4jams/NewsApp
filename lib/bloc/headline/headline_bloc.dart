import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/domain/constant.dart';
import 'package:news_app/helper/api_helper.dart';

import '../../models/top_headline_model.dart';
import 'headline_event.dart';
import 'headline_state.dart';

class HeadlineBloc extends Bloc<HeadlineEvent, HeadlineState> {
  ApiHelper apiHelper;
  HeadlineBloc({required this.apiHelper}) : super(HeadlineInitialState()) {
    on<HeadlineFetchEvent>((event, emit)async{
      emit(HeadlineLoadingState());
      try {
        dynamic mData=await apiHelper.getApi(url: Urls.topHeadlinesUrl);
        HeadlineNewsModel headlineNewsModel=HeadlineNewsModel.fromJson(mData);
        emit(HeadlineLoadedState(headlineArticles: headlineNewsModel.articles));
      } catch (e) {
       emit(HeadlineErrorState(message: e.toString()));
      }
    });
  }
}