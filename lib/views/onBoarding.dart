import 'package:flutter/material.dart';
import 'package:news_app/views/home_page.dart';

class OnBoarding extends StatefulWidget {
  const OnBoarding({super.key});

  @override
  State<OnBoarding> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
        child: Column(
          children: [
            Material(
              elevation: 3.0,
              borderRadius: BorderRadius.circular(25),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Image.asset("assets/images/building.jpg",fit: BoxFit.cover,
                  height: MediaQuery.of(context).size.height*0.65,
                  width: MediaQuery.of(context).size.width,),
              ),
            ),
            SizedBox(height: 30,),
            Text("Dont miss what happen in another\n part of the world",
            style: TextStyle(
              fontSize: 20,
              fontFamily: "Bold",
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 15,),
            Text("Get the latest news and updates\n from around the world",
            style: TextStyle(
              fontSize: 18,
              fontFamily: "SemiBold",
              color: Colors.black45,
            ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30,),
            ElevatedButton(onPressed: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomePage()));
            },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  fixedSize: Size(300, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: Text("Get Started!!!",style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontFamily: "SemiBold"
                ),))
          ],
        ),
      ),
    );
  }
}
