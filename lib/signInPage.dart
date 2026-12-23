import 'package:coffee_shop/utils/routes_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SignInpage extends StatefulWidget {
  const SignInpage({super.key});

  @override
  State<SignInpage> createState() => _SignInpageState();
}

class _SignInpageState extends State<SignInpage> {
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
              Text("Welcome back!\nGlad to see you, Again!",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 32,color: Colors.white),),
              SizedBox(height: 38,),
              Container(
                  child: TextFormField(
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
              SizedBox(height: 18,),
              Container(
                  child: TextFormField(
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
              SizedBox(height: 10,),
              Container(
                alignment: Alignment.topRight,
                child:Text(
                "Forget password?",
                style: TextStyle(color: Color(0xffC67C4E),fontWeight: FontWeight.bold,fontSize: 14),
                ),
              ),
              SizedBox(height: 45,),
              Container(
                height: 65,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12), // Set the radius here
                  color: Color(0xffC67C4E),
                ),
                child: TextButton(
                  onPressed: (){
                    Navigator.pushNamed(context,RouteName.homePage);
                  },

                  child: Center(
                    child: Text("Login",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 22,color: Colors.white),),
                  ),
                ),
              ),
              SizedBox(height: 30,),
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
                    "Or Login With",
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
              SizedBox(height: 30,),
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
              SizedBox(height: 28,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account?",
                    style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 16),
                  ),
                  SizedBox(width: 8,),
                  InkWell(
                    onTap: (){
                      Navigator.pushNamed(context,RouteName.signUpPage);

                    },
                    child: Text(
                      "Register",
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
