import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(

    debugShowCheckedModeBanner: false,
    home:Scaffold(
appBar: AppBar(
  backgroundColor: Colors.teal,
  title:Center(child: Text('Pargar Acadmy' ,style:TextStyle(fontSize: 30,color:Colors.white)),
),),
      body:Column(
        children: [
Row(
  children: [
    Expanded(
      child: Container(
        margin: EdgeInsets.only(left:10,top:10),
        padding: EdgeInsets.all(27),
        color:Colors.red,
        child:Center(child: Text("EnglishClass",style: TextStyle(color:Colors.white,fontSize: 30),)),),
    ),
    Expanded(
      child: Container(
        margin: EdgeInsets.only(right: 10,top:10),
        padding: EdgeInsets.all(18),
        color:Colors.grey,
        child:Column(
          children: [
            Text("ComputerClass",style:TextStyle(fontSize: 30,color:Colors.white)),
            Text("12:30:30",style:TextStyle(fontSize: 15,color:Colors.black))
          ],
        ),),
    ),
  ],
),
          Row(
            children: [
              Expanded(
                child: Container(
                  margin: EdgeInsets.only(left:10,top:10),
                  padding: EdgeInsets.all(40),
                  color:Colors.red,
                  child:Center(child: Text("EnglishClass",style: TextStyle(color:Colors.white,fontSize: 30),)),),
              ),
              Expanded(
                child: Container(
                  margin: EdgeInsets.only(right: 10,top:10),
                  padding: EdgeInsets.all(18),
                  color:Colors.grey,
                  child:Column(
                    children: [
                      Text("ComputerClass",style:TextStyle(fontSize: 30,color:Colors.white)),
                      Text("12:30:30",style:TextStyle(fontSize: 15,color:Colors.black))
                    ],
                  ),),
              ),
            ],
          ),
        ],
      ),
    ),
  ),);
}


