import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/science/science_bloc.dart';
import '../../bloc/science/science_event.dart';
import '../../bloc/science/science_state.dart';
import '../webview_page.dart';

class SciencePage extends StatefulWidget {
  const SciencePage({super.key});

  @override
  State<SciencePage> createState() => _SciencePageState();
}

class _SciencePageState extends State<SciencePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ScienceBloc>().add(ScienceFetchEvent());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Science News",style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: "Bold"
        ),),
        centerTitle: true,
      ),
      body:      BlocBuilder<ScienceBloc,ScienceState>(builder:(_,state){
        if(state is ScienceLoadingState){
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        if(state is ScienceErrorState){
          return Center(
            child: Text(state.message),
          );
        }
        if(state is ScienceLoadedState){
          return state.scienceArticles.isNotEmpty?SizedBox(
            // height: 300,
            child: ListView.builder(
              // shrinkWrap: true,
              // physics: NeverScrollableScrollPhysics(),
                itemCount: state.scienceArticles.length,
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
                          final url = state.scienceArticles[index].url;
                          if (url != null && Uri.tryParse(url)?.hasAbsolutePath == true) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => WebViewScreen(url: url,title: "Science New",),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Invalid URL")),
                            );
                          }
                        },

                        // contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                        title: Text(state.scienceArticles[index].title,maxLines: 2,overflow: TextOverflow.ellipsis,),
                        subtitle: Text(state.scienceArticles[index].description??"No Description",maxLines: 3,overflow: TextOverflow.ellipsis,),
                        //leading: CachedNetworkImage(imageUrl: state.allAppleNews[index].urlToImage??"no image",fit: BoxFit.cover,height:100,width: 100,),
                        leading: CachedNetworkImage(
                          imageUrl: state.scienceArticles[index].urlToImage?.isNotEmpty == true
                              ? state.scienceArticles[index].urlToImage!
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
