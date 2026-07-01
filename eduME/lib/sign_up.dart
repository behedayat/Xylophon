import 'package:flutter/material.dart';
import 'customHeader.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool isChecked = false;
  bool showPass = false;
  bool showConfirmPass = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [

            CustomHeader(title: "Sign up", showBack: true),

            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [

                  TextField(decoration: InputDecoration(labelText: "Username")),

                  SizedBox(height: 15),


                  TextField(decoration: InputDecoration(labelText: "Email")),

                  SizedBox(height: 15),


                  TextField(
                    decoration: InputDecoration(labelText: "Phone number"),
                  ),

                  SizedBox(height: 15),


                  TextField(
                    obscureText: !showPass,
                    decoration: InputDecoration(
                      labelText: "Password",
                      suffixIcon: IconButton(
                        icon: Icon(Icons.remove_red_eye),
                        onPressed: () {
                          setState(() {
                            showPass = !showPass;
                          });
                        },
                      ),
                    ),
                  ),

                  SizedBox(height: 15),


                  TextField(
                    obscureText: !showConfirmPass,
                    decoration: InputDecoration(
                      labelText: "Confirm password",
                      suffixIcon: IconButton(
                        icon: Icon(Icons.remove_red_eye),
                        onPressed: () {
                          setState(() {
                            showConfirmPass = !showConfirmPass;
                          });
                        },
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  
                  Row(
                    children: [
                      Checkbox(
                        value: isChecked,
                        onChanged: (value) {
                          setState(() {
                            isChecked = value!;
                          });
                        },
                      ),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            text: "I have read and agree to ",
                            style: TextStyle(color: Colors.grey),
                            children: [
                              TextSpan(
                                text: "the Term and Conditions.",
                                style: TextStyle(
                                  color: Color(0xFFF4B400),
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),

                  GestureDetector(
                    onTap: (){
                      Navigator.pushNamed(context,'/loginScreen');
                    },
                    child: Container(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: isChecked ? () {} : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[300],
                        ),
                        child: Text(
                          "Sign up",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
