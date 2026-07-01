import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:edume/customHeader.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  Future<void> openUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    Future<void> signInWithFacebook() async {
      try {
        final LoginResult result = await FacebookAuth.instance.login();

        if (result.status == LoginStatus.success) {
          final userData = await FacebookAuth.instance.getUserData();

          print("Name: ${userData['name']}");
          print("Email: ${userData['email']}");
        } else {
          print(result.status);
        }
      } catch (e) {
        print(e);
      }
    }
    return Scaffold(
      body: Column(
        children: [
        CustomHeader(title:"Sign In", showBack: false),
          SizedBox(height: 30),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(labelText: "Username"),
                ),
                SizedBox(height: 20),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Password",
                    suffixIcon: Icon(Icons.remove_red_eye),
                  ),
                ),

                SizedBox(height: 30),

                // دکمه Sign In
                Container(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                    ),
                    child: Text(
                      "Sign In",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                GestureDetector(onTap: (){
setState(() {
  Navigator.pushNamed(context,'/signUpScreeen');
});
                },
                    child: Text("Sign up")),
                SizedBox(height: 10),
                Text("Forgot your password?"),

                SizedBox(height: 30),


                GestureDetector(
                  onTap: () {
                    openUrl("https://www.facebook.com");
                  },
                  child: GestureDetector(
                    onTap: (){
                      setState(() {
                        signInWithFacebook();
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Log in with Facebook",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                // Google
                GestureDetector(
                  onTap: () {
                    openUrl("https://accounts.google.com");
                  },
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text("Log in with Google"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}