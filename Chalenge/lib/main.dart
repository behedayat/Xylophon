import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:audioplayers/audioplayers.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}
class _MyAppState extends State<MyApp> {
  bool isClicked =false;
  bool isPlay=false;
  bool isPlayi=false;
  bool isPlaying=false;
  bool isPlaing=false;
  final AudioPlayer player=AudioPlayer();
 void playAudio(String audioName)async{
  await player.stop();
  await player.play(
    AssetSource("audios/$audioName.mp3")
  );
}
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Scaffold(
        backgroundColor: Colors.white,
        appBar:AppBar(
toolbarHeight: 80,
          title:Text("Media Palyer ",style :GoogleFonts.lobster(fontSize:40,fontWeight: FontWeight.bold,color: Colors.white,shadows :[Shadow(
              offset: Offset(3, 3),
              blurRadius: 4,
              color:Colors.black),] ,)),
          centerTitle: true,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/back.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        body:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
        Center(
          child:Column(
            children: [
         Container(
          width: 440,
            height: 90,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(16),
            ),

            child: Column(
              children: [
                Row(
                  children: [
                    SizedBox(width: 5,),
                  CircleAvatar(
                          radius: 25,
                          backgroundImage: AssetImage('assets/images/ahmad.png'),
                        ),
                SizedBox(width: 10,),
                Row(
                  children: [
                    Text(
                              'Ahmad Zahir',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    SizedBox(width:130),

                    ElevatedButton(onPressed:() async{

                      playAudio("ahmad");
                    },
                      style:ElevatedButton.styleFrom(
                        shape:CircleBorder(),
                        padding:EdgeInsets.all(7) ,
                        backgroundColor: Colors.grey[50],
                        elevation: 6,
                      ),
                      child: Icon(Icons.replay,color:Colors.black),),

                    ElevatedButton(onPressed:()async{
setState(() {
  isClicked =!isClicked;
});
                      playAudio("ahmad");
                    },
                      style:ElevatedButton.styleFrom(
                        shape:CircleBorder(),
                        padding:EdgeInsets.all(17) ,
                        backgroundColor: Colors.grey[50],
                        elevation: 6,
                      ),
                      child: Icon(isClicked ? Icons.pause : Icons.play_circle,size:30,color:Colors.black
                      ),)
                  ],
                ),


                ],
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(width: 60,),
                    Text("01:10"),
                    SizedBox(width: 5,),
                    Expanded(
                      flex:1,
                      child: Container(
                        height: 4,
                        color: Colors.black87,
                      ),
                    ),
                    CircleAvatar(
                      radius: 6,
                      backgroundColor: Colors.black87,
                    ),
                    Expanded(
                      flex:3,
                      child: Container(
                        height: 1,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(width: 5,),
                    Text("04:50"),SizedBox(width: 17,),



                  ],
                      ),


                  ],
                )



                ),
              SizedBox(height: 20,),
              Container(
                  width: 440,
                  height: 90,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Column(
                    children: [
                      Row(
                        children: [
                          SizedBox(width: 5,),
                          CircleAvatar(
                            radius: 25,
                            backgroundImage: AssetImage('assets/images/farhad.png'),
                          ),
                          SizedBox(width: 10,),
                          Row(
                            children: [
                              Text(
                                'Farhad Darya',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width:130),

                              ElevatedButton(onPressed:()async{

                                playAudio("farhad");
                              },
                                style:ElevatedButton.styleFrom(
                                  shape:CircleBorder(),
                                  padding:EdgeInsets.all(7) ,
                                  backgroundColor: Colors.grey[50],
                                  elevation: 6,
                                ),
                                child: Icon(Icons.replay,color:Colors.black),),

                              ElevatedButton(onPressed:()async{
setState(() {
  isPlay=!isPlay;
});
                                playAudio("farhad");
                              },
                                style:ElevatedButton.styleFrom(
                                  shape:CircleBorder(),
                                  padding:EdgeInsets.all(17) ,
                                  backgroundColor: Colors.grey[50],
                                  elevation: 6,
                                ),
                                child: Icon(isPlay ? Icons.pause : Icons.play_circle,size:30,color:Colors.black
                                ),),
                            ],
                          ),


                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(width: 60,),
                          Text("00:12"),
                          SizedBox(width: 5,),
                          Expanded(
                            flex:1,
                            child: Container(
                              height: 4,
                              color: Colors.black87,
                            ),
                          ),
                          CircleAvatar(
                            radius: 6,
                            backgroundColor: Colors.black87,
                          ),
                          Expanded(
                            flex:100,
                            child: Container(
                              height: 1,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(width: 5,),
                          Text("03:20"),SizedBox(width: 17,),



                        ],
                      ),


                    ],
                  )



              ),
              SizedBox(height: 20,),
              Container(
                  width: 440,
                  height: 90,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Column(
                    children: [
                      Row(
                        children: [
                          SizedBox(width: 5,),
                          CircleAvatar(
                            radius: 25,
                            backgroundImage: AssetImage('assets/images/aryana.png'),
                          ),
                          SizedBox(width: 10,),
                          Row(
                            children: [
                              Text(
                                'Aryana Sayeed',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width:123),

                              ElevatedButton(onPressed:()async{

                                playAudio("aryana");
                              },
                                style:ElevatedButton.styleFrom(
                                  shape:CircleBorder(),
                                  padding:EdgeInsets.all(7) ,
                                  backgroundColor: Colors.grey[50],
                                  elevation: 6,
                                ),
                                child: Icon(Icons.replay,color:Colors.black),),

                              ElevatedButton(onPressed:()async{
                                setState(() {
                                  isPlayi=!isPlayi;
                                });
                                playAudio("aryana");
                              },
                                style:ElevatedButton.styleFrom(
                                  shape:CircleBorder(),
                                  padding:EdgeInsets.all(17) ,
                                  backgroundColor: Colors.grey[50],
                                  elevation: 6,
                                ),
                                child: Icon(isPlayi ? Icons.pause : Icons.play_circle,size:30,color:Colors.black
                                ),),
                            ],
                          ),


                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(width: 60,),
                          Text("03:10"),
                          SizedBox(width: 5,),
                          Expanded(
                            flex:8,
                            child: Container(
                              height: 4,
                              color: Colors.black87,
                            ),
                          ),
                          CircleAvatar(
                            radius: 6,
                            backgroundColor: Colors.black87,
                          ),
                          Expanded(
                            flex:1,
                            child: Container(
                              height: 1,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(width: 5,),
                          Text("04:00"),SizedBox(width: 17,),



                        ],
                      ),


                    ],
                  )



              ),
              SizedBox(height: 20,),
              Container(
                  width: 440,
                  height: 90,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Column(
                    children: [
                      Row(
                        children: [
                          SizedBox(width: 5,),
                          CircleAvatar(
                            radius: 25,
                            backgroundImage: AssetImage('assets/images/mir.png'),
                          ),
                          SizedBox(width: 10,),
                          Row(
                            children: [
                              Text(
                                'Mir Maftoon',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width:138),

                              ElevatedButton(onPressed:()async{

                                playAudio("mir");
                              },
                                style:ElevatedButton.styleFrom(
                                  shape:CircleBorder(),
                                  padding:EdgeInsets.all(7) ,
                                  backgroundColor: Colors.grey[50],
                                  elevation: 6,
                                ),
                                child: Icon(Icons.replay,color:Colors.black),),

                              ElevatedButton(onPressed:()async{
setState(() {
  isPlaying=!isPlaying;
});
                                playAudio("mir");
                              },
                                style:ElevatedButton.styleFrom(
                                  shape:CircleBorder(),
                                  padding:EdgeInsets.all(17) ,
                                  backgroundColor: Colors.grey[50],
                                  elevation: 6,
                                ),
                                child: Icon(isPlaying ? Icons.pause : Icons.play_circle,size:30,color:Colors.black
                                ),),
                            ],
                          ),


                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(width: 60,),
                          Text("00:30"),
                          SizedBox(width: 5,),
                          Expanded(
                            flex:1,
                            child: Container(
                              height: 4,
                              color: Colors.black87,
                            ),
                          ),
                          CircleAvatar(
                            radius: 6,
                            backgroundColor: Colors.black87,
                          ),
                          Expanded(
                            flex:9,
                            child: Container(
                              height: 1,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(width: 5,),
                          Text("05:02"),SizedBox(width: 17,),



                        ],
                      ),


                    ],
                  )



              ),
              SizedBox(height: 20,),
              Container(
                  width: 440,
                  height: 90,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Column(
                    children: [
                      Row(
                        children: [
                          SizedBox(width: 5,),
                          CircleAvatar(
                            radius: 25,
                            backgroundImage: AssetImage('assets/images/ghazal.png'),
                          ),
                          SizedBox(width: 10,),
                          Row(
                            children: [
                              Text(
                                'Ghazal Sadat',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width:130),

                              ElevatedButton(onPressed:()async{

                                playAudio("ghazal");
                              },
                                style:ElevatedButton.styleFrom(
                                  shape:CircleBorder(),
                                  padding:EdgeInsets.all(7) ,
                                  backgroundColor: Colors.grey[50],
                                  elevation: 6,
                                ),
                                child: Icon(Icons.replay,color:Colors.black),),

                              ElevatedButton(onPressed:()async{
                                setState(() {
                                  isPlaing=!isPlaing;
                                });
playAudio("ghazal");

                              },
                                style:ElevatedButton.styleFrom(
                                  shape:CircleBorder(),
                                  padding:EdgeInsets.all(17) ,
                                  backgroundColor: Colors.grey[50],
                                  elevation: 6,
                                ),
                                child: Icon(isPlaing ? Icons.pause : Icons.play_circle,size:30,color:Colors.black
                                ),),
                            ],
                          ),


                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(width: 60,),
                          Text("02:40"),
                          SizedBox(width: 5,),
                          Expanded(
                            flex:3,
                            child: Container(
                              height: 4,
                              color: Colors.black87,
                            ),
                          ),
                          CircleAvatar(
                            radius: 6,
                            backgroundColor: Colors.black87,
                          ),
                          Expanded(
                            flex:3,
                            child: Container(
                              height: 1,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(width: 5,),
                          Text("03:30"),SizedBox(width: 17,),



                        ],
                      ),


                    ],
                  )



              ),
              SizedBox(height: 20,),

Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    ElevatedButton(onPressed: (){},
      style:ElevatedButton.styleFrom(

        padding:EdgeInsets.all(10) ,
        backgroundColor: Colors.grey[50],
        elevation: 6,
      ),
      child: Text("Previous",style:TextStyle(color:Colors.black,fontWeight: FontWeight.bold),),
    ),
    SizedBox(width:30),
    ElevatedButton(onPressed: (){},
      style:ElevatedButton.styleFrom(

        padding:EdgeInsets.all(10) ,
        backgroundColor: Colors.grey[50],
        elevation: 6,
      ),
      child: Text("Next" ,style:TextStyle(color:Colors.black,fontWeight: FontWeight.bold),),),

  ],
)
            ],
          ),
        ),


            ],

            )
          ],
        )
      ),
    );
  }
}


