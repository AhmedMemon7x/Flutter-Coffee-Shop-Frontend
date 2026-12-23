import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Profilepage extends StatefulWidget {
  const Profilepage({super.key});

  @override
  State<Profilepage> createState() => _ProfilepageState();
}

class _ProfilepageState extends State<Profilepage> {
String name="";
String email="";
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    SharedPreferences userData = await SharedPreferences.getInstance();
    setState(() {
      name=userData.getString('userName')??"user";
      email=userData.getString("userEmail")??"xyz@gmail.com";
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        // backgroundColor: Colors.black,
        // appBar: AppBar(
        //   title: Text("Profile",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
        //   centerTitle: true,
        // ),
        body:Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 50.0),
              child: Center(child: CircleAvatar(backgroundImage: AssetImage("assets/img_1.png"),radius: 80,)),
            ),
            SizedBox(height: 16,),
            Center(child: Text("$name",style: TextStyle(fontSize: 24,fontWeight: FontWeight.w500),),),
            SizedBox(height: 2,),
            Center(child: Text("$email",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,letterSpacing: 1),),),
            Expanded(
                child: Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(top: 30),
                  decoration: BoxDecoration(
                      color: Color(0xffedd6c8),
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(40),topRight: Radius.circular(40))
                  ),
                  child:Padding(
                    padding: const EdgeInsets.symmetric(vertical: 22,horizontal: 6),
                    child: Column(children: [
                      Container(
                          child:InkWell(
                            onTap: () {
                              print('Button tapped!');
                            },
                            child: Container(
                              width: double.infinity, // Full width
                              padding: EdgeInsets.symmetric(vertical: 16), // Vertical padding
                              decoration: BoxDecoration(
                                color: Color(0xffedd6c8),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 20), // 20px from left
                                  Icon(Icons.person, color: Color(0xffc67c4e)), // Prefix icon
                                  SizedBox(width: 20), // Space between icon and text
                                  Expanded(
                                    child: Text(
                                      "Edit Profile",
                                      style: TextStyle(color: Color(0xffc67c4e),fontWeight: FontWeight.bold, fontSize: 16),
                                    ),
                                  ),
                                  Icon(Icons.arrow_forward_ios, color: Color(0xffc67c4e), size: 18), // Suffix icon
                                  SizedBox(width: 20), // 20px from right
                                ],
                              ),
                            ),
                          )

                      ),
                      SizedBox(height: 3,),
                      Container(
                          child:InkWell(
                            onTap: () {
                              print('Button tapped!');
                            },
                            child: Container(
                              width: double.infinity, // Full width
                              padding: EdgeInsets.symmetric(vertical: 16), // Vertical padding
                              decoration: BoxDecoration(
                                color: Color(0xffedd6c8),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 20), // 20px from left
                                  Icon(Icons.gps_fixed, color: Color(0xffc67c4e)), // Prefix icon
                                  SizedBox(width: 20), // Space between icon and text
                                  Expanded(
                                    child: Text(
                                      "Edit Address",
                                      style: TextStyle(color: Color(0xffc67c4e), fontSize: 16,fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Icon(Icons.arrow_forward_ios, color: Color(0xffc67c4e), size: 18), // Suffix icon
                                  SizedBox(width: 20), // 20px from right
                                ],
                              ),
                            ),
                          )

                      ),
                      SizedBox(height: 3,),
                      Container(
                          child:InkWell(
                            onTap: () {
                              print('Button tapped!');
                            },
                            child: Container(
                              width: double.infinity, // Full width
                              padding: EdgeInsets.symmetric(vertical: 16), // Vertical padding
                              decoration: BoxDecoration(
                                color: Color(0xffedd6c8),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 20), // 20px from left
                                  Icon(Icons.track_changes, color: Color(0xffc67c4e)), // Prefix icon
                                  SizedBox(width: 20), // Space between icon and text
                                  Expanded(
                                    child: Text(
                                      "Track Order",
                                      style: TextStyle(color: Color(0xffc67c4e), fontSize: 16,fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Icon(Icons.arrow_forward_ios, color: Color(0xffc67c4e), size: 18), // Suffix icon
                                  SizedBox(width: 20), // 20px from right
                                ],
                              ),
                            ),
                          )

                      ),
                      SizedBox(height: 3,),
                      Container(
                          child:InkWell(
                            onTap: () {
                              print('Button tapped!');
                            },
                            child: Container(
                              width: double.infinity, // Full width
                              padding: EdgeInsets.symmetric(vertical: 16), // Vertical padding
                              decoration: BoxDecoration(
                                color: Color(0xffedd6c8),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 20), // 20px from left
                                  Icon(Icons.book, color: Color(0xffc67c4e)), // Prefix icon
                                  SizedBox(width: 20), // Space between icon and text
                                  Expanded(
                                    child: Text(
                                      "Order History",
                                      style: TextStyle(color: Color(0xffc67c4e),fontWeight: FontWeight.bold, fontSize: 16),
                                    ),
                                  ),
                                  Icon(Icons.arrow_forward_ios, color: Color(0xffc67c4e), size: 18), // Suffix icon
                                  SizedBox(width: 20), // 20px from right
                                ],
                              ),
                            ),
                          )

                      ),
                      SizedBox(height: 3,),
                      Container(
                          child:InkWell(
                            onTap: () {
                              print('Button tapped!');
                            },
                            child: Container(
                              width: double.infinity, // Full width
                              padding: EdgeInsets.symmetric(vertical: 16), // Vertical padding
                              decoration: BoxDecoration(
                                color: Color(0xffedd6c8),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 20), // 20px from left
                                  Icon(Icons.notifications, color: Color(0xffc67c4e)), // Prefix icon
                                  SizedBox(width: 20), // Space between icon and text
                                  Expanded(
                                    child: Text(
                                      "Notifications",
                                      style: TextStyle(color: Color(0xffc67c4e),fontWeight: FontWeight.bold, fontSize: 16),
                                    ),
                                  ),
                                  Icon(Icons.arrow_forward_ios, color: Color(0xffc67c4e), size: 18), // Suffix icon
                                  SizedBox(width: 20), // 20px from right
                                ],
                              ),
                            ),
                          )

                      ),
                      SizedBox(height: 3),
                      Container(
                          child:InkWell(
                            onTap: () {
                              print('Button tapped!');
                            },
                            child: Container(
                              width: double.infinity, // Full width
                              padding: EdgeInsets.symmetric(vertical: 16), // Vertical padding
                              decoration: BoxDecoration(
                                color: Color(0xffedd6c8),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 20), // 20px from left
                                  Icon(Icons.credit_card, color: Color(0xffc67c4e)), // Prefix icon
                                  SizedBox(width: 20), // Space between icon and text
                                  Expanded(
                                    child: Text(
                                      "Card Details",
                                      style: TextStyle(color: Color(0xffc67c4e),fontWeight: FontWeight.bold, fontSize: 16),
                                    ),
                                  ),
                                  Icon(Icons.arrow_forward_ios, color: Color(0xffc67c4e), size: 18), // Suffix icon
                                  SizedBox(width: 20), // 20px from right
                                ],
                              ),
                            ),
                          )

                      ),
                      SizedBox(height: 3,),
                      Container(
                          child:InkWell(
                            onTap: () {
                              print('Button tapped!');
                            },
                            child: Container(
                              width: double.infinity, // Full width
                              padding: EdgeInsets.symmetric(vertical: 16), // Vertical padding
                              decoration: BoxDecoration(
                                color: Color(0xffedd6c8),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 20), // 20px from left
                                  Icon(Icons.help, color: Color(0xffc67c4e)), // Prefix icon
                                  SizedBox(width: 20), // Space between icon and text
                                  Expanded(
                                    child: Text(
                                      "Help Center",
                                      style: TextStyle(color: Color(0xffc67c4e),fontWeight: FontWeight.bold, fontSize: 16),
                                    ),
                                  ),
                                  Icon(Icons.arrow_forward_ios, color: Color(0xffc67c4e), size: 18), // Suffix icon
                                  SizedBox(width: 20), // 20px from right
                                ],
                              ),
                            ),
                          )

                      ),
                    ],),
                  ),

                ))

          ],
        ),

      ),
    );
  }
}
