import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Notifications",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
          centerTitle: true,
        ),
        body:ListView.builder(
            itemCount: 1,
            itemBuilder: (context, index){
              return ListTile(
                leading: CircleAvatar(
                    backgroundImage: AssetImage("assets/coffee2.png")
                ),
                title: Text("Coffee Mocha"),
                subtitle: Text("To be Deliverd "),
                trailing: Text("\$ 4.99",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),

              );
            }),

      ),
    );
  }
}
