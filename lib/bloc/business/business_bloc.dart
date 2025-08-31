import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/constant.dart';
import '../../helper/api_helper.dart';
import '../../models/business_model.dart';
import 'business_event.dart';
import 'business_state.dart';

class BusinessBloc extends Bloc<BusinessEvent, BusinessState> {
  ApiHelper apiHelper;
  BusinessBloc({required this.apiHelper}) : super(BusinessInitialState()) {
    on<BusinessFetchEvent>((event, emit) async {
      emit(BusinessLoadingState());
      try {
        dynamic mData = await apiHelper.getApi(url: Urls.businessUrl);
        BusinessNewsModel businessNewsModel = BusinessNewsModel.fromJson(mData);
        emit(BusinessLoadedState(businessArticles: businessNewsModel.articles));
      } catch (e) {
        emit(BusinessErrorState(message: e.toString()));
      }
    });
  }}