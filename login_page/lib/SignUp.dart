import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login Page',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Login page'),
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
                    Color(0xFFf8ba8d),
                    Color(0xFFf9832d),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),


            Center(
              child: Container(
                width: 400,
                height: 500,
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
                        "Login to to MillApp",
                        style: TextStyle(fontSize: 30,color: Colors.white,fontWeight: FontWeight.bold),

                      ),
                    ),

                    SizedBox(height: 30,),
                    Center(
                      child: TextField(
                        //  obscureText: true,
                        cursorColor: Colors.white,
                        style: TextStyle(color: Colors.white ),
                        decoration: InputDecoration(
                          //border: InputBorder.none,
                          icon: Icon(Icons.person,color: Colors.white,),
                          hintText: "UserName or Email",
                          hintStyle: TextStyle(color: Colors.white),

                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                    Center(
                      child: TextField(
                        obscureText: true,
                        cursorColor: Colors.white,
                        style: TextStyle(color: Colors.white ),
                        decoration: InputDecoration(
                          //border: InputBorder.none,
                          icon: Icon(Icons.lock,color: Colors.white,),
                          hintText: "Password",
                          hintStyle: TextStyle(color: Colors.white),

                        ),
                      ),
                    ),
                    SizedBox(height: 30,),
                    Container(
                      width: 350,
                      height: 40,

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Center(child: Text("Login",style: TextStyle(color: Colors.white),)),




                    ),
                    SizedBox(height: 40,),

                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Don't have an account?  ",style: TextStyle(color: Colors.white,)),
                          Text("Sign up" ,style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),

                        ],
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
