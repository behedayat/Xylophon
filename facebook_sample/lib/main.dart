import 'package:flutter/material.dart';



void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          backgroundColor: Colors.white,

          leading:Padding(
            padding:const EdgeInsets.all(8) ,
            child :CircleAvatar(
              radius:17,
              backgroundImage: AssetImage("images/person11.jpg"),
            ),
          ),

          actions: [
            Icon(Icons.group, color: Color.fromARGB(255, 67, 67, 67)),
            SizedBox(width: 50),
            Icon(Icons.search, color: Color.fromARGB(255, 67, 67, 67)),
            SizedBox(width: 50),
            Icon(Icons.person, color: Color.fromARGB(255, 67, 67, 67)),
            SizedBox(width: 50),

            Icon(Icons.notifications, color: Color.fromARGB(255, 67, 67, 67)),
            SizedBox(width: 50),
            Icon(Icons.home, color: Color.fromARGB(255, 67, 67, 67)),
            SizedBox(width: 40),
          ],

        ),
        body: Center(
          child: Column(
            children: [
              SizedBox(height: 15),
              Row(
                children:[
                  SizedBox(width: 10),
                  Text("Benazir Hedayat", style:TextStyle( fontSize: 18,
                    fontWeight: FontWeight.bold,),),
                  Icon(Icons.arrow_forward,  size:25,color: Colors.black),
                  SizedBox(width: 230),
                  Icon(Icons.menu, color: Colors.black),

                ], ),
              SizedBox(height: 10),
              Stack(
                clipBehavior:Clip.none,
                alignment:Alignment.center,
                children:[
                  Container(
                    width: 500,
                    height:200,
                    padding: EdgeInsets.all((5)),
                    color:Colors.blue,


                  ),
                  Positioned(
                      top:80,left:130,
                      child:
                      CircleAvatar(
                        radius: 90,
                        backgroundColor:Color.fromARGB(255, 182, 180, 180),

                        child:  CircleAvatar(
                          radius: 87,
                          backgroundImage: AssetImage("images/person11.jpg"),
                        ),

                      )
                  ), ],),
              SizedBox(height: 60),
              Text("Benazir Hedayat(بينظیر)"
                , style:TextStyle( fontSize: 25,
                  fontWeight: FontWeight.bold,),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    margin:EdgeInsets.all(10),
                    padding:EdgeInsets.all(10),
                    color:Colors.white,
                    child: Text("Add to Story" ,style:TextStyle(fontSize:15,color:Colors.blue),),
                  ),
                  Container(

                    margin:EdgeInsets.all(10),
                    padding:EdgeInsets.all(10),
                    color:Colors.blue,
                    child: Text("Edit Profile" ,style:TextStyle(fontSize:15,color:Color.fromARGB(255, 0, 0, 0)),),
                  ),
                  Container(

                    margin:EdgeInsets.all(10),
                    padding:EdgeInsets.all(10),
                    color:Colors.blue,
                    child: Icon(Icons.menu, color: Colors.black,
                    ),
                  ),
                ],
              ),





              Row(
                children: [
                  Column(
                    children:[
                      SizedBox(height: 20),
                      Row(
                        children:[ Icon(Icons.home, color: Colors.black),
                          SizedBox(width: 15),
                          Text("From Kbaul_Afghanistan"
                            , style:TextStyle( fontSize: 20,
                              fontWeight: FontWeight.bold,),

                          ),

                        ],),SizedBox(height: 15),

                      Row(
                        children:[
                          SizedBox(width: 11),
                          Icon(Icons.location_on, color: Colors.black),
                          SizedBox(width: 10),
                          Text("Lives in Kabul_Afghanistan"
                            , style:TextStyle( fontSize: 20,
                              fontWeight: FontWeight.bold,),
                          ),
                        ],
                      ),SizedBox(height: 15),

                      Row(
                        children:[
                          SizedBox(width: 22),
                          Icon(Icons.work, color: Colors.black),
                          SizedBox(width: 10),
                          Text("Work in GeoTek_In Company"
                            , style:TextStyle( fontSize: 20,
                              fontWeight: FontWeight.bold,),
                          ),
                        ],
                      ),SizedBox(height: 15),

                      Row(
                        children:[
                          SizedBox(width: 40),
                          Icon(Icons.school, color: Colors.black),
                          SizedBox(width: 10),
                          Text("Studies in CTI (Code To Inspire)"
                            , style:TextStyle( fontSize: 20,
                              fontWeight: FontWeight.bold,),
                          ),

                        ],
                      ),


                    ],
                  ),
                ],
              ),





            ], ),



        ),
      ),
    ),
  );



}