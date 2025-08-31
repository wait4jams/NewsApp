import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/constant.dart';
import '../../helper/api_helper.dart';
import '../../models/entertainment_model.dart';
import 'entertainment_event.dart';
import 'entertainment_state.dart';

class EntertainmentBloc extends Bloc<EntertainmentEvent, EntertainmentState> {
  ApiHelper apiHelper;
  EntertainmentBloc({required this.apiHelper}) : super(EntertainmentInitialState()) {
    on<EntertainmentFetchEvent>((event, emit) async {
      emit(EntertainmentLoadingState());
      try {
        dynamic mData = await apiHelper.getApi(url: Urls.entertainmentUrl);
        EntertainmentNewsModel entertainmentNewsModel = EntertainmentNewsModel.fromJson(mData);
        emit(EntertainmentLoadedState(entertainmentArticles: entertainmentNewsModel.articles));
      } catch (e) {
        emit(EntertainmentErrorState(message: e.toString()));
      }
    });
  }}