import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:MillApp/main_screens/SignUp.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import '../widgets/Cards.dart';
import '../components/constant.dart';
import 'package:MillApp/widgets/TextField.dart';
import 'package:MillApp/widgets/SignUpContainer.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MillApp',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'MillApp'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;

  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  _onAlertButtonPressed(context) {
    Alert(
      context: context,


      content: Column(children: [
        Text( "Sorry!" ,style: TextStyle(fontSize: 36,fontWeight: FontWeight.bold),),
        Text( "You don't have any account",textAlign: TextAlign.center,),

      ],),

      buttons: [

        DialogButton(
          color: kBlueColor,
          child: Text(
            "Please Sign Up",
            style: TextStyle(color: Colors.black, fontSize: 18,fontWeight: FontWeight.bold
            ),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ],
    ).show();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        child: Stack(
          children: [

            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    kBrightOrange,
                    kDarkOrange,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),


            Center(
              child: Container(
                width: 400,
                height: 700,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Text(
                          "Login to MillApp",
                          style: TextStyle(fontSize: 30,color: Colors.white,fontWeight: FontWeight.bold),

                      ),
                    ),

                    SizedBox(height: 30,),
                    Center(
                      child: textField(
                        label: "Username or Email",
                        icon: Icons.person,
                      ),
                    ),
                    SizedBox(height: 20,),
                    GestureDetector(
                      onTap: (){
                        setState(() {
                          _onAlertButtonPressed(context);
                        });
                      },
                      child: Center(
                        child: Cards(
                          text: "Continue",
                            color: kWhiteColor.withOpacity(0.4), icon: null,),
                      ),

                        ),

                    SizedBox(height: 10,),
                    Row(children: [
                      Expanded(child: Divider()),
                      SizedBox(width: 5,),
                      Text("or",style: TextStyle(color: Colors.white),),
                      SizedBox(width: 5,),
                      Expanded(child: Divider()),
                    ],),
                    SizedBox(height: 30,),

                    Cards(
                        icon: Icons.g_mobiledata,
                      text: "Continue with Google",
                      color: kBlueColor,
                    ),
                    SizedBox(height: 10,),
                    Cards(
                      icon: Icons.apple,
                      text: "Continue with Apple",
                      color: kBlueColor,
                    ),

                    SizedBox(height: 50,),

                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Don't have a MillApp account?  ",style: TextStyle(color: Colors.white,)),


                        ],
                      ),
                    ),
                    SizedBox(height: 15,),
                    GestureDetector(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context)=>const SignUp()),
                        );
                      },
                      child: SignUpContainer(

                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}








