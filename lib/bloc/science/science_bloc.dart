import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/bloc/science/science_event.dart';
import 'package:news_app/bloc/science/science_state.dart';

import '../../domain/constant.dart';
import '../../helper/api_helper.dart';
import '../../models/science_model.dart';

class ScienceBloc extends Bloc<ScienceEvent, ScienceState> {
  ApiHelper apiHelper;

  ScienceBloc({required this.apiHelper}) : super(ScienceInitialState()) {
    on<ScienceFetchEvent>((event, emit) async {
      emit(ScienceLoadingState());
      try {
        dynamic mData = await apiHelper.getApi(url: Urls.scienceUrl);
        ScienceNewsModel scienceNewsModel = ScienceNewsModel.fromJson(mData);
        emit(ScienceLoadedState(scienceArticles: scienceNewsModel.articles));
      } catch (e) {
        emit(ScienceErrorState(message: e.toString()));
      }
    });
  }
}