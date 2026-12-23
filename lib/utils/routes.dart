import 'package:coffee_shop/StartingPage.dart';
import 'package:coffee_shop/detailsPage.dart';
import 'package:coffee_shop/homePage.dart';
import 'package:coffee_shop/orderPage.dart';
import 'package:coffee_shop/signInPage.dart';
import 'package:coffee_shop/signUpPage.dart';
import 'package:coffee_shop/utils/routes_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Routes{
  static Route<dynamic> generateRoute(RouteSettings settings){
    switch(settings.name){
      case RouteName.startingPage:
        return MaterialPageRoute(builder: (context)=> Startingpage());
      case RouteName.signUpPage:
        return MaterialPageRoute(builder: (context)=> Signuppage());
      case RouteName.signInPage:
        return MaterialPageRoute(builder: (context)=> SignInpage());
      case RouteName.homePage:
        return MaterialPageRoute(builder: (context)=> Homepage());
      case RouteName.detailsPage:
        return MaterialPageRoute(builder: (context)=> Detailspage(data: settings.arguments as Map,));
      case RouteName.orderPage:
        return MaterialPageRoute(builder: (context)=> Orderpage(data2: settings.arguments as Map,));
      default:
    return MaterialPageRoute(builder: (context){
      return Scaffold(
        body: Center(child: Text("No Route Error 404"),),
      );
    });

    }
  }
}