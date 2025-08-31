import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/constant.dart';
import '../../helper/api_helper.dart';
import '../../models/general_model.dart';
import 'general_event.dart';
import 'general_state.dart';

class GeneralBloc extends Bloc<GeneralEvent, GeneralState> {
  ApiHelper apiHelper;
  GeneralBloc({required this.apiHelper}) : super(GeneralInitialState()) {
    on<GeneralFetchEvent>((event, emit) async {
      emit(GeneralLoadingState());
      try {
        dynamic mData = await apiHelper.getApi(url: Urls.generalUrl);
        GeneralNewsModel generalNewsModel = GeneralNewsModel.fromJson(mData);
        emit(GeneralLoadedState(generalArticles: generalNewsModel.articles));
      } catch (e) {
        emit(GeneralErrorState(message: e.toString()));
      }
    });
  }}