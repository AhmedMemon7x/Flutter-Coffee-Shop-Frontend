import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Userorders extends StatefulWidget {
  const Userorders({super.key});

  @override
  State<Userorders> createState() => _UserordersState();
}

class _UserordersState extends State<Userorders> {
  String coffeeImg="";
   List<dynamic> orderData=[];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    setState(() {
      orderData.add(sp.getString('title'));
      orderData.add(sp.getInt('noOfCoffee'));
      orderData.add(sp.getString('img'));
      coffeeImg=sp.getString('img')!;
      orderData.add(sp.getString('totBill'));
      for(int i=0;i<4;i++){
        print(orderData[i].toString());
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      home: Scaffold(
        // backgroundColor: Colors.black,
        appBar: AppBar(
          // backgroundColor: Colors.black,
          title: Text("Your Orders",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
          centerTitle: true,
        ),
        body:ListView.builder(
            itemCount: 1,
            itemBuilder: (context, index){
              return Padding(
                padding: const EdgeInsets.only(top: 16.0,bottom: 14,left: 10,right: 12),
                child: Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Container(
                    decoration: BoxDecoration(
                    // color: Color(0xffedd6c8),
                      borderRadius: BorderRadius.circular(12)
                    ),
                    height: 170,
                    padding: EdgeInsets.all(10),
                    child: Row(
                      children: [
                        // Image section
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            orderData[2],
                            width: 150,
                            height: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 16),

                        // Details section
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                orderData[0],
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 8),
                              Text("Coffees Ordered: ${orderData[1]}",),
                              Text("Total Bill: \$ ${orderData[3]}"),
                              Text("Status: Delivered Soon"),
                              SizedBox(height: 8),
                              Align(
                                alignment: Alignment.bottomCenter,
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    // Navigate or perform action
                                  },
                                  icon: Icon(Icons.check_circle),
                                  label: Text("Confirm"),
                                  style: ElevatedButton.styleFrom(
                                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );

            }),
          
      ),
    );
  }
}
