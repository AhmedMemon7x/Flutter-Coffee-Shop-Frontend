import 'package:coffee_shop/utils/routes_name.dart';
import 'package:flutter/material.dart';

class Startingpage extends StatelessWidget {
  const Startingpage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SafeArea(child: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            Image(image:
            AssetImage("assets/welcome.png"),
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.cover,
              height: 470,
            ),    
        Container(
              child: Center(child: Text("Fall in Love with \nCoffee in Blissful \n Delight!",textAlign: TextAlign.center,style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold,color: Colors.white),)),
            ),
            SizedBox(height: 12,),
            Container(
              child: Center(child: Text("Welcome to our cozy coffee corner, where\nevery cup is delightful to you",textAlign: TextAlign.center,style: TextStyle(fontSize: 18,color: Color(0xffE3E3E3)),)),
            ),
            SizedBox(height: 12,),
            Container(
              height: 70,
              width: 360,
              margin: EdgeInsets.only(top: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16), // Set the radius here
                color: Color(0xffC67C4E),
              ),
              child: TextButton(
                onPressed: (){
                Navigator.pushNamed(context,RouteName.signUpPage);
                },

                child: Center(
                  child: Text("Get Started",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 24,color: Colors.white),),
                ),
              ),
            ),

          ],
        ),
      )),
    );
  }
}
