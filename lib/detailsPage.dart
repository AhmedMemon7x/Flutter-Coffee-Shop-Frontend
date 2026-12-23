import 'package:coffee_shop/utils/routes_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

class Detailspage extends StatefulWidget {
  dynamic data;
  Detailspage({super.key,required this.data});

  @override
  State<Detailspage> createState() => _DetailspageState();
}

class _DetailspageState extends State<Detailspage> {
  int selectedBoxIndex = -1;

  @override
  Widget build(BuildContext context) {
print(widget.data);
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Details",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
          leading: IconButton(
            padding: EdgeInsets.only(left: 40),
            icon: Icon(Icons.arrow_back_ios,size: 22,),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          centerTitle: true,
          actions: [
             Padding(
               padding: EdgeInsets.only(right: 40),
               child: Image.asset(
                       'assets/heart.png',
               ),
             ),
          ],
        ),

        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 24,right: 24,top: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: 380,
                    height: 220,
                    child:  ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        widget.data["img"],
                        fit: BoxFit.fill,
                      ),

                    ),
                  ),
                  Row(
                    children: [
                      Expanded(child:
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                              padding: EdgeInsets.only(top: 15),
                              child: Text(widget.data["name"],style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),)
                          ),
                          Text("Ice/Hot",style: TextStyle(color: Colors.grey),),
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Row(
                              // mainAxisAlignment: MainAxisAlignment.,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                ImageIcon(

                                  AssetImage('assets/star.png',),
                                  color: Colors.orangeAccent,
                                ),
                                Text(widget.data["rating"]["rate"].toString(),style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                                Text("(233)",style: TextStyle(color: Colors.grey,fontSize: 14),),
                              ],
                            ),
                          )
                        ],
                      )
                      ),
                      Expanded(
                          child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                color: Color(0xfff9f2ed),
                                borderRadius: BorderRadius.circular(12)
                            ),
                            child: ImageIcon(
                              AssetImage('assets/bike.png'),
                              size: 50,
                              color: Color(0xffc67c4e),
                            ),
                          ),
                          SizedBox(width: 15,),
                          Container(
                            decoration: BoxDecoration(
                                color: Color(0xfff9f2ed),
                                borderRadius: BorderRadius.circular(12)
                            ),
                            child: ImageIcon(
                              AssetImage('assets/bean.png'),
                              size: 50,
                              color: Color(0xffc67c4e),
                            ),
                          ),
                          SizedBox(width: 15,),
                          Container(
                            decoration: BoxDecoration(
                                color: Color(0xfff9f2ed),
                                borderRadius: BorderRadius.circular(12)
                            ),
                            child: ImageIcon(
                              AssetImage('assets/milk.png'),
                              size: 50,
                              color: Color(0xffc67c4e),
                            ),
                          )
                        ],
                      ))
                    ],
                  ),
                  SizedBox(height: 20,),
                  Divider(
                    color: Color(0xffe3e3e3),     // Line color
                    thickness: 1,           // Line thickness
                  ),
                  SizedBox(height: 4,),
                  Text("Description",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                  SizedBox(height: 8,),
                  ReadMoreText(
                    widget.data["description"],
                    trimMode: TrimMode.Line,
                    trimLines: 3,
                    colorClickableText: Color(0xffc67c4e),
                    trimCollapsedText: 'Read more',
                    trimExpandedText: 'Read less',
                    style: TextStyle(fontSize: 16,color: Colors.grey),
                    moreStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Color(0xffc67c4e)),
                    lessStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Color(0xffc67c4e)),),
                  SizedBox(height: 24,),
                  Text("Size",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                  SizedBox(height: 14,),
                  Center(
                     child: Row(
                      // mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (index) {
                        List<String> sizes = ['S', 'M', 'L'];
                      bool isSelected = selectedBoxIndex == index;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                             selectedBoxIndex = index;
                        });
                      },
                      child: Container(
                        width: 100,
                        height: 45,
                        margin: EdgeInsets.only(right: 21),
                        decoration: BoxDecoration(
                          color: isSelected ? Color(0xfff9f2ed) : Colors.white,
                          border: Border.all(
                            color: isSelected ? Color(0xffc67c4e): Color(0xffe3e3e3),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Center(
                          child: Text(
                              sizes[index],
                            style: TextStyle(
                              color: isSelected ? Color(0xffc67c4e) : Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 15
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
                  SizedBox(height: 14,),
                ],
              ),
            ),
            SizedBox(height: 20,),
            Expanded(
                child: Container(
              width: double.infinity,
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                      flex: 1,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 30,),
                          Padding(
                            padding: const EdgeInsets.only(left: 25),
                            child: Text("Price",style: TextStyle(color: Colors.grey,fontSize: 16),),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 25),
                            child: Text("\$ "+widget.data["price"].toString(),style: TextStyle(color: Color(0xffc67c4e),fontWeight: FontWeight.bold,fontSize: 20),),
                          )
                        ],
                      )
                  ),
                  Expanded(flex: 2,
                      child:Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                         SizedBox(height: 30,),
                          InkWell(
                            onTap:(){
                              Navigator.pushNamed(context,RouteName.orderPage,arguments: {
                                'name': widget.data["name"],
                                "description": widget.data["description"],
                                "price":widget.data["price"],
                                "img": widget.data["img"]
                              });
                            } ,
                            child: Container(
                              width: 250,
                              height: 55,
                              decoration: BoxDecoration(
                                color: Color(0xffc67c4e),
                                borderRadius: BorderRadius.circular(12)
                              ),
                              child: Center(child: Text("Buy Now",style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),),),
                            ),
                          ),
                        ],
                      )
                  )
                ],
              ),
            ))
          ],
        )
      ),
    );
  }
}
