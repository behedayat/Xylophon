import 'package:MillApp/components/constant.dart';
import 'package:flutter/material.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'package:MillApp/main_screens/Profile.dart';
import '../widgets/SignUpContainer.dart';
import 'package:MillApp/widgets/TextField.dart';

import '../main.dart';

void main() {
  runApp(const SignUp());
}

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SignUp page',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'SignUp page'),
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

   bool hidePassword=true;
   _onAlertButtonPressed(context) {
     Alert(
       context: context,


       content: Column(children: [
         Text( "Congratulations" ,style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),

SizedBox(height: 15,)
       ],),

       buttons: [

         DialogButton(
           color: Colors.blue,
           child: Text(
             "Continue",
             style: TextStyle(color: Colors.black, fontSize: 18,fontWeight: FontWeight.bold
             ),
           ),
           onPressed: () {
             Navigator.of(context,rootNavigator: true).pop();
             Navigator.push(
               context,
               MaterialPageRoute(builder: (context) => Profile(),),
             );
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
                height: 600,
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
                  children: [
                    Center(
                      child: Text(
                        "SignUp to MillApp",
                        style: TextStyle(fontSize: 30,color: Colors.white,fontWeight: FontWeight.bold),

                      ),
                    ),
                    SizedBox(height: 40,),
                    Center(
                      child: textField(
                        icon:Icons.person,
                        label:"UserName",

                      ),                    ),

                    SizedBox(height: 30,),
                    Center(
                      child: textField(label: "Email",icon: Icons.email,)
                    ),
                    SizedBox(height: 20,),
                    Center(
                      child: TextField(
                        obscureText: true,
                        cursorColor: Colors.white,
                        obscuringCharacter: "*",
                        style: TextStyle(color: Colors.white ),
                        decoration: InputDecoration(
                          icon: Icon(Icons.lock,color: Colors.white,),
                          hintText: "Password",
                          hintStyle: TextStyle(color: Colors.white),
                          label: Text("Password",style :TextStyle(color: Colors.white),),
                          suffixIcon: IconButton(onPressed: (){
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          }, icon:Icon(hidePassword ?Icons.visibility:Icons.visibility_off))

                        ),
                      ),
                    ),
                    SizedBox(height: 80,),
                    GestureDetector(
                      onTap: (){
                        setState(() {
                          _onAlertButtonPressed(context);
                        });
                      },
                      child: SignUpContainer(),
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
