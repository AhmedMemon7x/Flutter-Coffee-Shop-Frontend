import 'package:coffee_shop/utils/routes_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quickalert/quickalert.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Signuppage extends StatefulWidget {

  const Signuppage({super.key});

  @override
  State<Signuppage> createState() => _SignuppageState();
}

class _SignuppageState extends State<Signuppage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController confirmPassController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SafeArea(child: Scaffold(
        backgroundColor: Colors.black,
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                child: Center(child: ImageIcon(AssetImage("assets/logoCoffee.png"),size: 120,color: Color(0xffC67C4E),),),
              ),
              Text("Hello, Register here \nto get started.",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 32,color: Colors.white),),
              SizedBox(height: 25,),
              Container(
                  child: TextFormField(
                    controller: nameController,
                    style: TextStyle(color: Colors.white,fontSize: 16),
                    decoration: InputDecoration(
                      hintText: "Full Name",
                      hintStyle: TextStyle(color: Colors.grey,fontSize: 16),
                      contentPadding: EdgeInsets.only(top: 20,bottom: 20,left: 15),
                      fillColor: Color(0xff313131),
                      filled: true,
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)
                      ),
                      enabledBorder:OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)
                      ),
                    ),
                  )
              ),
              SizedBox(height: 14,),
              Container(
                  child: TextFormField(
                    controller: emailController,
                    style: TextStyle(color: Colors.white,fontSize: 16),
                    decoration: InputDecoration(
                      hintText: "Email Address",
                      hintStyle: TextStyle(color: Colors.grey,fontSize: 16),
                      contentPadding: EdgeInsets.only(top: 20,bottom: 20,left: 15),
                      fillColor: Color(0xff313131),
                      filled: true,
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)
                      ),
                      enabledBorder:OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)
                      ),
                    ),
                  )
              ),
              SizedBox(height: 14,),
              Container(
                  child: TextFormField(
                    controller: passController,
                    obscureText: true,
                    style: TextStyle(color: Colors.white,fontSize: 16),
                    decoration: InputDecoration(
                      hintText: "Password",
                      hintStyle: TextStyle(color: Colors.grey,fontSize: 16),
                      contentPadding: EdgeInsets.only(top: 20,bottom: 20,left: 15),
                      fillColor: Color(0xff313131),
                      filled: true,
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)
                      ),
                      enabledBorder:OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)
                      ),
                    ),
                  )
              ),
              SizedBox(height: 14,),
              Container(
                  child: TextFormField(
                    obscureText: true,
                    controller: confirmPassController,
                    style: TextStyle(color: Colors.white,fontSize: 16), // Changes the text color
                    decoration: InputDecoration(
                      hintText: "Confirm Password",
                      hintStyle: TextStyle(color: Colors.grey,fontSize: 16),
                      contentPadding: EdgeInsets.only(top: 20,bottom: 20,left: 15),
                      fillColor: Color(0xff313131),
                      filled: true,
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)
                      ),
                      enabledBorder:OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)
                      ),
                    ),
                  )
              ),
              SizedBox(height: 25,),
              Container(
                height: 65,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12), // Set the radius here
                  color: Color(0xffC67C4E),
                ),
                child: TextButton(
                  onPressed: ()async{
                    SharedPreferences signUp = await SharedPreferences.getInstance();
                    signUp.setString("userName", nameController.text);
                    signUp.setString("userEmail", emailController.text);
                    signUp.setString("userPass", passController.text);

                    if(passController.text==confirmPassController.text)
                    {
                      QuickAlert.show(
                        context: context,
                        confirmBtnColor: Color(0xff313131),
                        type: QuickAlertType.success,
                        title: 'Account Created!',
                        text: 'Welcome to our Coffee Shop!',
                        onConfirmBtnTap: () {
                          Navigator.pushNamed(context,RouteName.homePage);
                        },

                      );
                    }
                    // Navigator.pushNamed(context,RouteName.homePage);
                  },

                  child: Center(
                    child: Text("Register",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 22,color: Colors.white),),
                  ),
                ),
              ),
              SizedBox(height: 25,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.only(right: 10),
                      height: 1,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    "Or Register With",
                    style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
                  ),
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.only(left: 10),
                      height: 1,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                Container(
                  width: 110,
                  height: 65,
                  decoration: BoxDecoration(
                    color: Color(0xff313131),
                    borderRadius: BorderRadius.circular(8)
                    
                  ),
                  child: Icon(Icons.facebook,color: Colors.white,size: 38,),
                ),
                Container(
                    width: 110,
                    height: 65,
                    decoration: BoxDecoration(
                        color: Color(0xff313131),
                        borderRadius: BorderRadius.circular(8)

                    ),
                    child: Icon(Icons.g_mobiledata,color: Colors.white,size: 60,),
                  ),
                Container(
                    width: 110,
                    height: 65,
                    decoration: BoxDecoration(
                        color: Color(0xff313131),
                        borderRadius: BorderRadius.circular(8)

                    ),
                    child: Icon(Icons.apple,color: Colors.white,size: 38,),
                  ),
              ],),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account?",
                    style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 16),
                  ),
                  SizedBox(width: 8,),
                  InkWell(
                    onTap: ()async{

                      Navigator.pushNamed(context,RouteName.signInPage);

                    },
                    child: Text(
                      "Login",
                      style: TextStyle(color: Color(0xffC67C4E),fontWeight: FontWeight.bold,fontSize: 16),
                    ),
                  ),
                ],
              )

            ],
          ),
        ),
      )),
    );
  }
}
