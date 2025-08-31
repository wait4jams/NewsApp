import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/constant.dart';
import '../../helper/api_helper.dart';
import '../../models/health_model.dart';
import 'health_event.dart';
import 'health_state.dart';

class HealthBloc extends Bloc<HealthEvent, HealthState> {
  ApiHelper apiHelper;

  HealthBloc({required this.apiHelper}) : super(HealthInitialState()) {
    on<HealthFetchEvent>((event, emit) async {
      emit(HealthLoadingState());
      try {
        dynamic mData = await apiHelper.getApi(url: Urls.healthUrl);
        HealthNewsModel healthNewsModel = HealthNewsModel.fromJson(mData);
        emit(HealthLoadedState(healthArticles: healthNewsModel.articles));
      } catch (e) {
        emit(HealthErrorState(message: e.toString()));
      }
    });
  }
}