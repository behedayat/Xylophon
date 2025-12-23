import 'package:flutter/material.dart';

void main() {
  runApp(const Audio());
}

class Audio extends StatefulWidget {
  const Audio({super.key});


  State<Audio> createState() => _MyAppState();
}

class _MyAppState extends State<Audio> {
int number=1;
void show(){
  setState(() {
    if(number<=10){
      number++;

    }else{
      number=1;
    }
  });
}



  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    throw UnimplementedError();
  }}



  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    VoidCallback? show;
    var number;
    return MaterialApp(
      debugShowCheckedModeBanner:false,
     home:Scaffold(
       appBar:AppBar(
         backgroundColor: Colors.black,
         leading:Icon(Icons.eleven_mp ,color:Colors.white,size:40),
         title:Text("Sounds"),
         actions:[
           Icon(Icons.home),
         ],

       ),
       body:Column(
         mainAxisAlignment: MainAxisAlignment.center,
         children:[
Text("Score ",style:TextStyle(fontSize:40,color:Colors.black),),
           ElevatedButton(onPressed: (){}, child:Text("click"),),

         ],
       )
     ),

    );
  }

