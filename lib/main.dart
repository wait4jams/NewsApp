import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/views/home_page.dart';
import 'package:news_app/views/onBoarding.dart';

import 'bloc/apple/apple_bloc.dart';
import 'bloc/business/business_bloc.dart';
import 'bloc/entertainment/entertainment_bloc.dart';
import 'bloc/general/general_bloc.dart';
import 'bloc/headline/headline_bloc.dart';
import 'bloc/health/health_bloc.dart';
import 'bloc/science/science_bloc.dart';
import 'bloc/sport/sport_bloc.dart';
import 'bloc/tesla/tesla_bloc.dart';
import 'helper/api_helper.dart';

void main(){
  runApp(MultiBlocProvider(providers: [
    BlocProvider(create:(context)=>AppleBloc(apiHelper: ApiHelper()),),
    BlocProvider(create:(context)=>HeadlineBloc(apiHelper: ApiHelper()),),
    BlocProvider(create:(context)=>TeslaBloc(apiHelper: ApiHelper()),),
    BlocProvider(create:(context)=>BusinessBloc(apiHelper: ApiHelper()),),
    BlocProvider(create:(context)=>EntertainmentBloc(apiHelper: ApiHelper()),),
    BlocProvider(create:(context)=>GeneralBloc(apiHelper: ApiHelper()),),
    BlocProvider(create:(context)=>HealthBloc(apiHelper: ApiHelper()),),
    BlocProvider(create:(context)=>ScienceBloc(apiHelper: ApiHelper()),),
    BlocProvider(create:(context)=>SportBloc(apiHelper: ApiHelper()),),
  ], child:MyApp()));
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:OnBoarding() ,
      debugShowCheckedModeBanner: false,
    );
  }
}
