import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/bloc/tesla/tesla_event.dart';
import 'package:news_app/views/webview_page.dart';

import '../bloc/tesla/tesla_bloc.dart';
import '../bloc/tesla/tesla_state.dart';

class AllNewsPage extends StatefulWidget {
  const AllNewsPage({super.key});

  @override
  State<AllNewsPage> createState() => _AllNewsPageState();
}

class _AllNewsPageState extends State<AllNewsPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<TeslaBloc>().add(FetchTeslaNewsEvent());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("All News"),
        centerTitle: true,
      ),
      body:      BlocBuilder<TeslaBloc,TeslaState>(builder:(_,state){
        if(state is TeslaLoadingState){
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        if(state is TeslaErrorState){
          return Center(
            child: Text(state.msg),
          );
        }
        if(state is TeslaSuccessState){
          return state.allTeslaNews.isNotEmpty?SizedBox(
            // height: 300,
            child: ListView.builder(
                // shrinkWrap: true,
                // physics: NeverScrollableScrollPhysics(),
                itemCount: state.allTeslaNews.length,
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
                          final url = state.allTeslaNews[index].url;
                          if (url != null && Uri.tryParse(url)?.hasAbsolutePath == true) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => WebViewScreen(url: url,title: "All News",),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Invalid URL")),
                            );
                          }
                        },

                        // contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                        title: Text(state.allTeslaNews[index].title,maxLines: 2,overflow: TextOverflow.ellipsis,),
                        subtitle: Text(state.allTeslaNews[index].description??"No Description",maxLines: 3,overflow: TextOverflow.ellipsis,),
                        //leading: CachedNetworkImage(imageUrl: state.allAppleNews[index].urlToImage??"no image",fit: BoxFit.cover,height:100,width: 100,),
                        leading: CachedNetworkImage(
                          imageUrl: state.allTeslaNews[index].urlToImage?.isNotEmpty == true
                              ? state.allTeslaNews[index].urlToImage!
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
