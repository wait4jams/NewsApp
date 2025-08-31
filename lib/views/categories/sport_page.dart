import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/bloc/sport/sport_event.dart';

import '../../bloc/sport/sport_bloc.dart';
import '../../bloc/sport/sport_state.dart';
import '../webview_page.dart';

class SportPage extends StatefulWidget {
  const SportPage({super.key});

  @override
  State<SportPage> createState() => _SportPageState();
}

class _SportPageState extends State<SportPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<SportBloc>().add(SportFetchEvent());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sports News",style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: "Bold"
        ),),
        centerTitle: true,
      ),
      body:      BlocBuilder<SportBloc,SportState>(builder:(_,state){
        if(state is SportLoadingState){
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        if(state is SportErrorState){
          return Center(
            child: Text(state.message),
          );
        }
        if(state is SportLoadedState){
          return state.sportArticles.isNotEmpty?SizedBox(
            // height: 300,
            child: ListView.builder(
              // shrinkWrap: true,
              // physics: NeverScrollableScrollPhysics(),
                itemCount: state.sportArticles.length,
                itemBuilder:(_,index){
                  return  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Material(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ListTile(
                        onTap: () {
                          final url = state.sportArticles[index].url;
                          if (url != null && Uri.tryParse(url)?.hasAbsolutePath == true) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => WebViewScreen(url: url,title: "Sport New",),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Invalid URL")),
                            );
                          }
                        },

                        // contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                        title: Text(state.sportArticles[index].title,maxLines: 2,overflow: TextOverflow.ellipsis,),
                        subtitle: Text(state.sportArticles[index].description??"No Description",maxLines: 3,overflow: TextOverflow.ellipsis,),
                        //leading: CachedNetworkImage(imageUrl: state.allAppleNews[index].urlToImage??"no image",fit: BoxFit.cover,height:100,width: 100,),
                        leading: CachedNetworkImage(
                          imageUrl: state.sportArticles[index].urlToImage?.isNotEmpty == true
                              ? state.sportArticles[index].urlToImage!
                              : 'https://dummyimage.com/100',
                          fit: BoxFit.cover,
                          height: 100,
                          width: 100,
                          errorWidget: (context, url, error) => Icon(Icons.broken_image),
                        ),

                        // trailing: Text(state.allAppleNews[index].publishedAt),
                      ),
                    ),
                  );
                }),
          ):Container(
            child: Center(
              child: Text("No Data"),
            ),
          );
        }
        return Container();

      }),
    );
  }
}
