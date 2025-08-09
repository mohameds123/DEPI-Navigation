import 'package:flutter/material.dart';
import 'package:navigaton/home_screen.dart';

class LoginScreen extends StatelessWidget {
   LoginScreen({super.key});
  TextEditingController emilController = TextEditingController();
  TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Login Screen",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: TextFormField(
                  controller: emilController,
                  decoration: InputDecoration(
                    fillColor: Colors.black12,
                    filled: true,
                    border: InputBorder.none,
                    hintText: "Enter Email"
                  ),
                ),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: TextFormField(
                  controller:passController,
                  decoration: InputDecoration(
                      fillColor: Colors.black12,
                      filled: true,
                      border: InputBorder.none,
                      hintText: "Enter Password"
                  ),
                ),
              ),
              InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen(
                      email: emilController.text,
                      pass: passController.text)));
                },
                child: Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: Center(
                    child: Text("Login",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.white
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
