import 'package:coffee_shop/utils/routes_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quickalert/quickalert.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Orderpage extends StatefulWidget {
  dynamic data2;
   Orderpage({super.key,required this.data2});

  @override
  State<Orderpage> createState() => _OrderpageState();
}

class _OrderpageState extends State<Orderpage> {
  bool servingType= true;
  bool isOrdered= false;
  int count=1;
  @override
  Widget build(BuildContext context) {

  double tot=((((widget.data2["price"]*count)*0.1+(count*widget.data2["price"]))+1));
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
        ),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: 10,),
                    Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: Color(0xffe3e3e3),
                        borderRadius: BorderRadius.circular(12)
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: InkWell(
                                onTap: (){
                                  setState(() {
                                    servingType = true;
                                  });},
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: servingType? Color(0xffc67c4e):Color(0xffe3e3e3) ,
                                      borderRadius: BorderRadius.circular(12)
                                  ),
                                  child: Center(child: Text("Deliver",style: TextStyle(color: servingType? Colors.white: Colors.black,fontSize: 18,fontWeight:servingType? FontWeight.bold: FontWeight.normal),),),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: InkWell(
                                  onTap: (){
                                    setState(() {
                                      servingType = false;
                                    });},
                                child: Container(
                                  decoration: BoxDecoration(
                                      color:servingType? Color(0xffe3e3e3):Color(0xffc67c4e),
                                      borderRadius: BorderRadius.circular(12)
                                  ),
                                  child: Center(child: Text("Pick Up",style: TextStyle(color:servingType? Colors.black: Colors.white,fontSize: 18,fontWeight:servingType? FontWeight.normal: FontWeight.bold),),),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24,),
                    Text("Delivery Address",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 19),),
                    SizedBox(height: 24,),
                    Text("Mubarak Colony",style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold),),
                    Text("House No:92/A, Hyderabad, Sindh ",style: TextStyle(color: Colors.grey),),
                    SizedBox(height: 16,),
                    Row(
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.3,
                          padding: EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            border: Border.all(width: 1,color: Colors.black),
                            borderRadius: BorderRadius.circular(18)
                          ),
                          child:Row(
                            children: [
                              SizedBox(width: 4,),
                              Icon(Icons.edit_location_outlined,size: 18,),
                              SizedBox(width: 4,),
                              Text("Edit Address",style: TextStyle(color: Colors.black,fontSize: 14),)
                            ],
                          ),
                        ),
                        SizedBox(width: 10,),
                        Container(
                          width: MediaQuery.of(context).size.width * 0.25,
                          padding: EdgeInsets.all(4),
                          decoration: BoxDecoration(
                              border: Border.all(width: 1,color: Colors.black),
                              borderRadius: BorderRadius.circular(18)
                          ),
                          child:Row(
                            children: [
                              SizedBox(width: 4,),
                              Icon(Icons.note_alt_outlined,size: 18,),
                              SizedBox(width: 4,),
                              Text("Add Note",style: TextStyle(color: Colors.black,fontSize: 14),)
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10,),
                    Divider(
                      color: Color(0xffe3e3e3),     // Line color
                      thickness: 1,           // Line thickness
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Container(
                            width: 50,
                            // height: 100,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.network(
                                widget.data2["img"],
                                fit: BoxFit.cover,
                              ),
                            ),
                        ),
                        SizedBox(width: 20,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                          Text(widget.data2["name"],style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold),),
                          Text("Deep Foam",style: TextStyle(color: Colors.grey),),
                        ],),
                        SizedBox(width: 110,),
                        Row(
                          children: [
                            InkWell(
                                onTap: () {
                                if(count!=1)
                                --count;
                                setState(() {

                                });
                                },
                                child:Image(image: AssetImage("assets/minus.png"))
                            ),

                            Padding(
                              padding: const EdgeInsets.only(left: 14.0,right: 14.0),
                              child: Text("$count",style: TextStyle(fontSize: 16,),),
                            ),
                            InkWell(
                              onTap: () {
                                ++count;
                                setState(() {

                                });
                              },
                              child:Image(image: AssetImage("assets/plus.png"))
                            )

                          ],
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Divider(
                      color: Color(0xffe3e3e3),     // Line color
                      thickness: 1,           // Line thickness
                    ),
                    SizedBox(height: 15,),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12)
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                ImageIcon(AssetImage("assets/discount.png"),color: Color(0xffc67c4e),),
                                SizedBox(width:10 ,),
                                Text("1 Discount is Applies",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),)
                              ],
                            ),
                            ImageIcon(AssetImage("assets/forward.png"))
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 30,),
                    Text("Payment Summary",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 19),),
                    SizedBox(height: 18,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("$count"+"x "+widget.data2["name"],style: TextStyle(fontSize: 18),),
                        Text("\$ "+(widget.data2["price"]*count).toStringAsFixed(2),style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                      ],
                    ),
                    SizedBox(height: 8,),
                    servingType?Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Delivery Fee",style: TextStyle(fontSize: 18),),
                        Text("\$ 1.0",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                      ],
                    ):SizedBox.shrink(),
                    SizedBox(height: 8,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Discount",style: TextStyle(fontSize: 18),),
                        Text("\$ "+((widget.data2["price"]*count)*0.1).toStringAsFixed(2),style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20,),
              Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 2.0),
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
                                    child: Text("Total Bill",style: TextStyle(color: Colors.grey,fontSize: 16),),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 25),
                                    child: Text("\$ "+(servingType?tot.toStringAsFixed(2):(tot-1).toStringAsFixed(2)),style: TextStyle(color: Color(0xffc67c4e),fontWeight: FontWeight.bold,fontSize: 20),),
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
                                    onTap:()async{
                                      SharedPreferences sp= await SharedPreferences.getInstance();
                                      sp.setString("totBill", tot.toStringAsFixed(2));
                                      sp.setInt("noOfCoffee", count);
                                      sp.setString("title", widget.data2["name"]);
                                      sp.setString("img", widget.data2["img"]);
                                      isOrdered? QuickAlert.show(
                                          context: context,
                                          confirmBtnColor: Color(0xff313131),
                                          type: QuickAlertType.success,
                                        title: 'Already Order!',
                                          text: 'Track Your Order Now',

                                      ):{QuickAlert.show(
                                       context: context,
                                       confirmBtnColor: Color(0xff313131),
                                       type: QuickAlertType.success,
                                       title: 'Order Confirmed!',
                                       text: 'Track Your Order Now',
                                     ),
                                     isOrdered=true};
                                    } ,
                                    child: Container(
                                      width: 250,
                                      height: 55,
                                      decoration: BoxDecoration(
                                          color: Color(0xffc67c4e),
                                          borderRadius: BorderRadius.circular(12)
                                      ),
                                      child: Center(child: Text("Order Now",style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),),),
                                    ),
                                  ),
                                ],
                              )
                          )
                        ],
                      ),
                    ),
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
