import 'package:canteen_feed/Screens/Admin/admin_home.dart';
import 'package:canteen_feed/Screens/forgot_password.dart';
//import 'package:canteen_feed/Screens/Admin/registeration_screen.dart';
import 'package:canteen_feed/Screens/Resident/resident_portal.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool obsure = true, ischecked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        // appBar: AppBar(
        //   backgroundColor: Colors.white,
        // ),
        body: Center(
            child: SingleChildScrollView(
          child: Column(
            children: [
              Text("LOGIN",
                  style: TextStyle(
                      fontSize: 40,
                      color: Colors.black,
                      fontWeight: FontWeight.bold)),
              Text(
                " you must login into your\n account to continue",
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                margin: EdgeInsets.all(15),
                height: 350,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.grey.withValues(alpha: 0.5),
                          spreadRadius: 2,
                          blurRadius: 12)
                    ]),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 250,
                        height: 50,
                        child: TextField(
                            decoration: InputDecoration(
                                border: OutlineInputBorder(),
                                labelText: "Username")),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      SizedBox(
                          width: 250,
                          height: 50,
                          child: TextField(
                            obscureText: obsure,
                            decoration: InputDecoration(
                                border: OutlineInputBorder(),
                                labelText: "Password",
                                suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        obsure = !obsure;
                                      });
                                    },
                                    icon: Icon(obsure
                                        ? Icons.visibility_off
                                        : Icons.visibility))),
                          )),
                      SizedBox(
                        height: 30,
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ResidentPortal()));
                        },
                        style: ElevatedButton.styleFrom(
                            minimumSize: Size(200, 45),
                            backgroundColor: Colors.amber[400],
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12))),
                        child: Text(
                          "Login",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                      ),
                    ]),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: ischecked,
                        onChanged: (value) {
                          setState(() {
                            ischecked = value!;
                          });
                        },
                      ),
                      Text(
                        "Remebmber Me",
                        style: TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                  TextButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => ForgotPassword()));
                      },
                      child: Text(
                        "Forgot Password?",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ))
                ],
              ),
              TextButton(
                  onPressed: () {},
                  child: RichText(
                      text: TextSpan(
                          text: "Are You an  ",
                          style: TextStyle(
                              fontWeight: FontWeight.normal,
                              color: Colors.black),
                          children: [
                        TextSpan(
                            text: "Admin",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF725FAA)),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => AdminHome()));
                              })
                      ])))
            ],
          ),
        )));
  }
}
