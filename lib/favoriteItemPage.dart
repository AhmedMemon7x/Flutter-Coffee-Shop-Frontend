import 'package:coffee_shop/utils/routes_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Favoriteitempage extends StatefulWidget {
  String itemName="Caffe Mocha",itemDes="Deep Foam",itemImg2="assets/coffee2.png",itemImg1="assets/bigC.png";
  var itemPrice=4.99;

 Favoriteitempage({super.key});

  @override
  State<Favoriteitempage> createState() => _FavoriteitempageState();
}

class _FavoriteitempageState extends State<Favoriteitempage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
        title: Text("Favorites",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
        centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.only(top: 10.0,right: 10,left: 10),
          child: Expanded(
            child: ListView.builder(
                itemCount: 1,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 30),
                    child: Row(
                      children: [
                        Expanded(
                            child: InkWell(
                              onTap:(){
                                Navigator.pushNamed(context, RouteName.detailsPage,
                                    arguments: {
                                      'name': widget.itemName,
                                      "description": widget.itemDes,
                                      "price":widget.itemPrice,
                                      "img": widget.itemImg1
                                    });
                              },
                              child: Container(
                                padding: EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12)
                                ),
                                child: Column(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.asset(
                                        'assets/coffee2.png',
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    SizedBox(height: 4,),
                                    Container(
                                        alignment: Alignment.centerLeft,
                                        child: Text("Caffe Mocha",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),textAlign: TextAlign.start,)
                                    ),
                                    Container(
                                        alignment: Alignment.centerLeft,
                                        child: Text("Deep Foam",style: TextStyle(color:Colors.grey,fontWeight: FontWeight.w400,fontSize: 13),)
                                    ),
                                    Container(
                                        child: Row(
                                          children: [
                                            Text("\$ 4.53",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),textAlign: TextAlign.start,),
                                            Spacer(),
                                            Container(
                                              padding: EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                  color: Color(0xffc67c4e),
                                                  borderRadius: BorderRadius.circular(6)
                                              ),
                                              child: Icon(Icons.add
                                                ,size: 18,color: Colors.white,),
                                            )
                                          ],
                                        )
                                    ),
                                    SizedBox(height: 10,)
                                  ],),
                              ),
                            )
                        ),
                        SizedBox(width: 25),
                        Expanded(
                            child: InkWell(
                              onTap:(){
                                Navigator.pushNamed(context, RouteName.detailsPage,
                                    arguments: {
                                      'name': widget.itemName,
                                      "description": widget.itemDes,
                                      "price":widget.itemPrice,
                                      "img": widget.itemImg1
                                    });
                              },
                              child: Container(
                                padding: EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12)
                                ),
                                child: Column(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.asset(
                                        'assets/coffeeone.png',
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    SizedBox(height: 4,),
                                    Container(
                                        alignment: Alignment.centerLeft,
                                        child: Text("Coffee Mocha",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),textAlign: TextAlign.start,)
                                    ),
                                    Container(
                                        alignment: Alignment.centerLeft,
                                        child: Text("Deep Foam",style: TextStyle(color:Colors.grey,fontWeight: FontWeight.w400,fontSize: 13),)
                                    ),
                                    Container(
                                        child: Row(
                                          children: [
                                            Text("\$ 4.53",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),textAlign: TextAlign.start,),
                                            Spacer(),
                                            Container(
                                              padding: EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                  color: Color(0xffc67c4e),
                                                  borderRadius: BorderRadius.circular(6)
                                              ),
                                              child: Icon(Icons.add
                                                ,size: 18,color: Colors.white,),
                                            )
                                          ],
                                        )
                                    ),
                                    SizedBox(height: 10,)
                                  ],),
                              ),
                            )
                        ),

                      ],
                    ),
                  );
                }
            ),
          ),
        ),
      ),);
  }
}
