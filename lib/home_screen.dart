import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  String email;
  String pass;
   HomeScreen({super.key,required this.email, required this.pass});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        spacing: 16,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text("Home Screen"),
          ),

          Center(
            child: Text(email),
          ),
          Center(
            child: Text(pass),
          ),
          IconButton(onPressed: (){
            Navigator.pop(context);
          }, icon: Icon(Icons.arrow_back))
        ],
      ),
    );
  }
}
