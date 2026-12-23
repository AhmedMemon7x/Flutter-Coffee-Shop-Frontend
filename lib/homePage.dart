import 'package:coffee_shop/favoriteItemPage.dart';
import 'package:coffee_shop/notificationPage.dart';
import 'package:coffee_shop/profilePage.dart';
import 'package:coffee_shop/userOrders.dart';
import 'package:coffee_shop/utils/routes_name.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;


String stringResponse="";
Map mapResponse={};
List products=[];
class Homepage extends StatefulWidget {
  // String itemName="Caffe Mocha",itemDes="Deep Foam",itemImg2="assets/coffee2.png",itemImg1="assets/bigC.png";
  // var itemPrice=4.99;

  Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  Future apicall()async{
    http.Response response;
    response=await http.get(Uri.parse("https://coffee-shop-api-sandy.vercel.app/api/v1/products"));
    stringResponse=response.body;
    products=json.decode(response.body);
  }
  @override
  void initState() {
    apicall();
    // TODO: implement initState
    super.initState();
  }
  String selectedArea = 'Mubarak Colony, Hyderabad'; // default selected area
  List<String> hyderabadAreas = [
    'Qasimabad, Hyderabad',
    'Latifabad, Hyderabad',
    'Hirabad, Hyderabad',
    'Gul Center, Hyderabad',
    'Saddar, Hyderabad',
    'Hyder Chowk, Hyderabad',
    'Thandi Sarak, Hyderabad',
    'Wadhu Wah, Hyderabad',
    'Mubarak Colony, Hyderabad',
  ];
  List<String> coffeeTypes = [
    "Espresso",
    "Americano",
    "Latte",
    "Cappuccino",
    "Mocha",
    "Macchiato",
    "Flat White",
    "Cold Brew",
    "Affogato",
    "Irish Coffee"
  ];

  @override
  Widget build(BuildContext context) {
// print(products[0]["title"]);
//   print(products[0]["rating"]["rate"].toString());
    return DefaultTabController(
       length: 4,
       child: SafeArea(
         child: Scaffold(
         body: TabBarView(children: [
    // MaterialApp(
    // home: SafeArea(child:
    // Scaffold(
    // backgroundColor: Colors.black,
    // body:
    Container(
      color: Colors.black,
      child: Padding(
      padding: const EdgeInsets.only(top: 18.0,right: 18.0,left: 18.0 ),
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Location",style: TextStyle(color: Color(0xffE3E3E3)),),
        Container(
          height: 30,
          padding: EdgeInsets.only(right: 12),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedArea,
              dropdownColor: Colors.black,
              icon: SizedBox.shrink(), // Hide default dropdown icon
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              onChanged: (String? newValue) {
                setState(() {
                  selectedArea = newValue!;
                });
              },

              // 👇 Custom display for selected item
              selectedItemBuilder: (BuildContext context) {
                return hyderabadAreas.map<Widget>((String area) {
                  return Row(
                    children: [
                      Text(area),
                      SizedBox(width: 4),
                      Text(
                        '▼',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  );
                }).toList();
              },

              // 👇 Dropdown menu items
              items: hyderabadAreas.map<DropdownMenuItem<String>>((String area) {
                return DropdownMenuItem<String>(
                  value: area,
                  child: Text(area),
                );
              }).toList(),
            ),
          ),
        ),
        SizedBox(height: 20,),
        Row(
      children: [
      Container(
      width: 300,
      child: TextFormField(
        style: TextStyle(color: Colors.white,fontSize: 16),
      decoration: InputDecoration(
      hintText: "Search coffee",
      hintStyle: TextStyle(color: Colors.white),
      contentPadding: EdgeInsets.only(top: 15,bottom: 15),
      fillColor: Color(0xff313131),
      filled: true,
      prefixIcon: Image(image: AssetImage("assets/search.png"),color: Colors.white,),
      focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12)
      ),
      enabledBorder:OutlineInputBorder(
      borderRadius: BorderRadius.circular(12)
      ),
      ),
      )
      ),
      Container(
      margin: EdgeInsets.only(left: 21),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
      color: Color(0xffC67C4E),
      borderRadius: BorderRadius.circular(12),

      ),
      child: Image(image: AssetImage("assets/setting.png"),color: Colors.white,),
      )
      ],
      ),
        SizedBox(height: 25,),
        Container(
      width: 380,
      child:
      Image(
      image: AssetImage("assets/banner.png"),
      fit: BoxFit.cover
      ,),
      ),
        SizedBox(height: 25,),
        Container(
      height: 40,
      child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 10,
      itemBuilder: (context, index) {
      return Container(
      width: 100,
      margin: EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
      color: Color(0xffC67C4E),
      borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
      child: Text(
      coffeeTypes[index],
      style: TextStyle(color: Colors.white),
      ),
      ),
      );
      },
      ),
      ),
        SizedBox(height: 25,),
      //   Expanded(
      // child: ListView.builder(
      // itemCount: products.length,
      // itemBuilder: (context, index) {
      // return Padding(
      // padding: const EdgeInsets.only(bottom: 30),
      // child: Row(
      // children: [
      // Expanded(
      // child: InkWell(
      //   onTap:(){
      //     Navigator.pushNamed(context, RouteName.detailsPage,
      //     arguments: {
      //       'name': widget.itemName,
      //       "description": widget.itemDes,
      //       "price":widget.itemPrice,
      //       "img": widget.itemImg1
      //     });
      //   },
      //   child: Container(
      //   padding: EdgeInsets.all(4),
      //   decoration: BoxDecoration(
      //   color: Colors.white,
      //   borderRadius: BorderRadius.circular(12)
      //   ),
      //   child: Column(
      //   children: [
      //   ClipRRect(
      //   borderRadius: BorderRadius.circular(12),
      //   // child: Image.asset(
      //   // products[index]["image"],
      //   // fit: BoxFit.cover,
      //   // ),
      //     child: SizedBox(
      //       height: 170, // set your desired height
      //       width: 170,  // set your desired width
      //       child: Image.network(
      //         products[index]["image"],
      //         fit: BoxFit.cover, // fills the box and crops if needed
      //       ),
      //     ),
      //   ),
      //   SizedBox(height: 4,),
      //   Container(
      //   alignment: Alignment.centerLeft,
      //   child: Text(products[index]["title"],style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),textAlign: TextAlign.start,)
      //   ),
      //   Container(
      //   alignment: Alignment.centerLeft,
      //   child: Text("Deep Foam",style: TextStyle(color:Colors.grey,fontWeight: FontWeight.w400,fontSize: 13),)
      //   ),
      //   Container(
      //   child: Row(
      //   children: [
      //   Text("\$ "+products[index]["price"].toString(),style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),textAlign: TextAlign.start,),
      //   Spacer(),
      //   Container(
      //   padding: EdgeInsets.all(8),
      //   decoration: BoxDecoration(
      //   color: Color(0xffc67c4e),
      //   borderRadius: BorderRadius.circular(6)
      //   ),
      //   child: Icon(Icons.add
      //   ,size: 18,color: Colors.white,),
      //   )
      //   ],
      //   )
      //   ),
      //   SizedBox(height: 10,)
      //   ],),
      //   ),
      // )
      // ),
      // SizedBox(width: 25),
      // Expanded(
      // child: InkWell(
      //   onTap:(){
      //     Navigator.pushNamed(context, RouteName.detailsPage,
      //         arguments: {
      //           'name': widget.itemName,
      //           "description": widget.itemDes,
      //           "price":widget.itemPrice,
      //           "img": widget.itemImg1
      //         });
      //   },
      //   child: Container(
      //   padding: EdgeInsets.all(4),
      //   decoration: BoxDecoration(
      //   color: Colors.white,
      //   borderRadius: BorderRadius.circular(12)
      //   ),
      //   child: Column(
      //   children: [
      //   ClipRRect(
      //   borderRadius: BorderRadius.circular(12),
      //   child: Image.asset(
      //   'assets/coffeeone.png',
      //   fit: BoxFit.cover,
      //   ),
      //   ),
      //   SizedBox(height: 4,),
      //   Container(
      //   alignment: Alignment.centerLeft,
      //   child: Text("Coffee Mocha",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),textAlign: TextAlign.start,)
      //   ),
      //   Container(
      //   alignment: Alignment.centerLeft,
      //   child: Text("Deep Foam",style: TextStyle(color:Colors.grey,fontWeight: FontWeight.w400,fontSize: 13),)
      //   ),
      //   Container(
      //   child: Row(
      //   children: [
      //   Text("\$ 4.53",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),textAlign: TextAlign.start,),
      //   Spacer(),
      //   Container(
      //   padding: EdgeInsets.all(8),
      //   decoration: BoxDecoration(
      //   color: Color(0xffc67c4e),
      //   borderRadius: BorderRadius.circular(6)
      //   ),
      //   child: Icon(Icons.add
      //   ,size: 18,color: Colors.white,),
      //   )
      //   ],
      //   )
      //   ),
      //   SizedBox(height: 10,)
      //   ],),
      //   ),
      // )
      // ),
      //
      // ],
      // ),
      // );
      // }
      // ),
      // ),
        Expanded(
          child: GridView.builder(
            itemCount: products.length,
            padding: const EdgeInsets.all(12),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // 2 items per row
              crossAxisSpacing: 16,
              mainAxisSpacing: 24,
              childAspectRatio: 0.68, // adjust based on your content height
            ),
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    RouteName.detailsPage,
                    arguments: {
                      'name': products[index]["title"],
                      "description": products[index]["description"],
                      "price": products[index]["price"],
                      "img": products[index]["image"],
                      "rating": products[index]["rating"]
                    },
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: SizedBox(
                          height: 150,
                          width: double.infinity,
                          child: Image.network(
                            products[index]["image"],
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        products[index]["title"],
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "Deep Foam",
                        style: TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                      Row(
                        children: [
                          Text(
                            "\$ ${products[index]["price"].toString()}",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
                          ),
                          Spacer(),
                          Container(
                            padding: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Color(0xffc67c4e),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Icon(Icons.add, size: 18, color: Colors.white),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          ),
        ),

      ],
           ),
         ),
    ),


    // second

         Favoriteitempage(),
         Userorders(),
           Profilepage()
         ]),
         bottomNavigationBar: Material(
         color: Colors.white,
           child: TabBar(
           padding: EdgeInsets.all(15),
         tabs: const [
           Tab(icon: ImageIcon(AssetImage("assets/homeIcon.png"))),
           Tab(icon: ImageIcon(AssetImage("assets/heartIcon.png"))),
           Tab(icon: ImageIcon(AssetImage("assets/bagIcon.png"))),
           Tab(icon: ImageIcon(AssetImage("assets/person5.png"),size: 28,)),
         ],

         labelColor: Color(0xffc67c4e),
         unselectedLabelColor: Color(0xff313131),

             indicator: UnderlineTabIndicator(
             borderRadius: BorderRadius.circular(12),
             borderSide: BorderSide(width: 5.0, color: Color(0xffc67c4e)),
             insets: EdgeInsets.symmetric(horizontal: 20.0),
           ),
         ),
         ),

         ),
       )
       );
       }
       }


    // c
//          ],
//          ),
//        ),
//        )
//       ),
//     );
//   }
// }
