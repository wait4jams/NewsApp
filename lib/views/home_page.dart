import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/views/webview_page.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../bloc/apple/apple_bloc.dart';
import '../bloc/apple/apple_event.dart';
import '../bloc/apple/apple_state.dart';
import '../bloc/headline/headline_bloc.dart';
import '../bloc/headline/headline_event.dart';
import '../bloc/headline/headline_state.dart';

import '../services/data.dart';
import 'all_news_page.dart';
import 'categories/business.dart';
import 'categories/entertainment_page.dart';
import 'categories/general_page.dart';
import 'categories/health_page.dart';
import 'categories/science_page.dart';
import 'categories/sport_page.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<CategoryModel>mCategory=[];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    mCategory=getCategory();
    context.read<AppleBloc>().add(FetchAppleNewsEvent());
    context.read<HeadlineBloc>().add(HeadlineFetchEvent());
    
  }
  int _currentIndex=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Flutter",style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              fontFamily: "Bold",
              color: Colors.black,
            ),),
            Text("News",style: TextStyle(
              color: Colors.blue,
              fontFamily: "Bold",
            ),)
          ],
        ),centerTitle: true,
        elevation: 0.0,
      ),
      body: SingleChildScrollView(
        child: Container(
          // margin: EdgeInsets.only(left: 10),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                Container(
            
                  height: 80,
                  child: ListView.builder(
                    shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: mCategory.length,
                      itemBuilder: (_,index){
                    return CategoryTile(image: mCategory[index].image, categoryName: mCategory[index].categoryName);
                  }),
                ),
                SizedBox(height: 30,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Breaking News!!",style: TextStyle(
                      fontSize: 20,
                      fontFamily: "Bold",
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),),
                    TextButton(onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => AllNewsPage(),));
                    }, child: Text("View All",style: TextStyle(
                      color: Colors.blue,
                      fontSize: 16,
                      fontFamily: "Bold",
                      fontWeight: FontWeight.bold,
                    ),),)
                  ],
                ),
                SizedBox(height: 10,),
            BlocBuilder<HeadlineBloc, HeadlineState>(
              builder: (_, state) {
                if (state is HeadlineLoadingState) {
                  return Center(child: CircularProgressIndicator());
                }

                if (state is HeadlineErrorState) {
                  return Center(child: Text(state.message));
                }

                if (state is HeadlineLoadedState) {
                  final articles = state.headlineArticles;
                  return articles.isNotEmpty
                      ? Column(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.20,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: CarouselSlider.builder(

                            itemCount: articles.length,
                            itemBuilder: (_, index, realIndex) {
                              final article = articles[index];
                              return GestureDetector(
                                onTap: () {
                                  final url = article.url;
                                  if (url != null && Uri.tryParse(url)?.hasAbsolutePath == true) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => WebViewScreen(url: url,title:"Top Headlines",),
                                      ),
                                    );
                                  }
                                },
                                child: Stack(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left:5,right:5),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: CachedNetworkImage(
                                          imageUrl: article.urlToImage?.isNotEmpty == true
                                              ? article.urlToImage!
                                              : 'https://dummyimage.com/600x400',
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                          height: double.infinity,
                                          errorWidget: (context, url, error) => Icon(Icons.broken_image),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 0,
                                      left: 0,
                                      right: 0,
                                      child: Container(
                                        margin: EdgeInsets.only(left:5,right:5),
                                        padding: EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: Colors.black38,
                                          borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(10),
                                            bottomRight: Radius.circular(10),
                                          ),
                                        ),
                                        child: Text(
                                          article.title,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                            options: CarouselOptions(
                              height: MediaQuery.of(context).size.height * 0.20,
                              autoPlay: true,
                              enlargeCenterPage: true,
                              enlargeStrategy: CenterPageEnlargeStrategy.height,
                              onPageChanged: (index, reason) {
                                setState(() {
                                  _currentIndex = index;
                                });
                              },
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      AnimatedSmoothIndicator(
                        activeIndex: _currentIndex,
                        count: articles.length,
                        effect: ExpandingDotsEffect(
                          dotColor: Colors.black,
                          dotHeight: 10,
                          dotWidth: 10,
                          activeDotColor: Colors.blue,
                        ),
                      ),
                    ],
                  )
                      : Center(child: Text("No Data"));
                }

                return Container();
              },
            ),


                SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Trending News!!",style: TextStyle(
                      fontSize: 20,
                      fontFamily: "Bold",
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),),
                   TextButton(onPressed: (){
                     Navigator.push(context, MaterialPageRoute(builder: (context) => AllNewsPage(),));
                   }, child: Text("View All",style: TextStyle(
                     color: Colors.blue,
                     fontSize: 16,
                     fontFamily: "Bold",
                     fontWeight: FontWeight.bold,
                   ),),)
                  ],
                ),
                SizedBox(height: 20,),
                BlocBuilder<AppleBloc,AppleState>(builder:(_,state){
                  if(state is AppleLoadingState){
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  if(state is AppleErrorState){
                    return Center(
                      child: Text(state.msg),
                    );
                  }
                  if(state is AppleSuccessState){
                    return state.allAppleNews.isNotEmpty?SizedBox(
                      // height: 300,
                      child: ListView.builder(
                        shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: state.allAppleNews.length,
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
                                    final url = state.allAppleNews[index].url;
                                    if (url != null && Uri.tryParse(url)?.hasAbsolutePath == true) {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => WebViewScreen(url: url,title: "Trending News",),
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text("Invalid URL")),
                                      );
                                    }
                                  },

                                  // contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                                  title: Text(state.allAppleNews[index].title,maxLines: 2,overflow: TextOverflow.ellipsis,),
                                  subtitle: Text(state.allAppleNews[index].description??"No Description",maxLines: 3,overflow: TextOverflow.ellipsis,),
                                  //leading: CachedNetworkImage(imageUrl: state.allAppleNews[index].urlToImage??"no image",fit: BoxFit.cover,height:100,width: 100,),
                                  leading: CachedNetworkImage(
                                    imageUrl: state.allAppleNews[index].urlToImage?.isNotEmpty == true
                                        ? state.allAppleNews[index].urlToImage!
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
              ],
            ),
          ),
        ),
      ),
    );
  }
  // Widget bottomIndicator(){
  //   return AnimatedSmoothIndicator(
  //     activeIndex: _currentIndex,
  //     count: state.headlineArticles.length,
  //     effect: ExpandingDotsEffect(
  //       dotColor: Colors.black,
  //       dotHeight: 15,
  //       dotWidth: 15,
  //       activeDotColor: Colors.blue,
  //     ),
  //   );
  // }
 // Widget sliderItem({required String image,required String name,required int index}){
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 10),
//       child:Stack(
//         children: [
//           ClipRRect(
//               borderRadius: BorderRadius.circular(10),
//               child: Image.asset(image,fit: BoxFit.cover,width: MediaQuery.of(context).size.width,
//                 height: MediaQuery.of(context).size.height*0.20,)),
//           Positioned(
//             bottom: 0,
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 10),
//               height: MediaQuery.of(context).size.height*0.08,
//               width: MediaQuery.of(context).size.width,
//               decoration: BoxDecoration(
//                 color: Colors.black38,
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(10),
//                   bottomRight: Radius.circular(10),
//                 ),
//
//               ),
//               child: Text(name,style: TextStyle(color: Colors.white,
//               fontSize:16,
//                 fontFamily: "SemiBold",
//                 fontWeight: FontWeight.bold,
//               ),),
//             ),
//           )
//         ],
//       ) ,
//     );
//   }
}
class CategoryTile extends StatelessWidget {
  final image,categoryName;
   CategoryTile({super.key,required this.image,required this.categoryName});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        if(categoryName=="Business"){
          Navigator.push(context, MaterialPageRoute(builder: (context) => BusinessPage(),));
        }
        if(categoryName=="General"){
          Navigator.push(context, MaterialPageRoute(builder: (context) => GeneralPage(),));
        }
        if(categoryName=="Health"){
          Navigator.push(context, MaterialPageRoute(builder: (context) => HealthPage(),));
        }
        if(categoryName=="Entertainment"){
          Navigator.push(context, MaterialPageRoute(builder: (context) => EntertainmentPage(),));
        }
        if(categoryName=="Sports"){
          Navigator.push(context, MaterialPageRoute(builder: (context) => SportPage(),));
        }
        if(categoryName=="Science"){
          Navigator.push(context, MaterialPageRoute(builder: (context) => SciencePage(),));
        }
      },
      child: Container(
        margin: EdgeInsets.only(right: 14),
        child: Stack(
          children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.asset(image,width: 120,height:80 ,fit: BoxFit.cover,)),
            Container(
              height: 80,
              width: 120,
             decoration: BoxDecoration(
               color: Colors.black38,
               borderRadius: BorderRadius.circular(6),
             ),
              child: Center(child: Text(categoryName,style: TextStyle(color: Colors.white,
              fontSize: 14,
                fontFamily: "Bold",
                fontWeight: FontWeight.bold,
              ),)),
            )
          ],
        ),
      ),
    );
  }

}
