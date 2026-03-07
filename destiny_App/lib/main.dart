import 'package:destiny_app/story.dart';
import 'package:destiny_app/story_brain.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'dart:math';



void main() => runApp(Destiny());

class Destiny extends StatelessWidget {
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:false,
      theme: ThemeData.dark(),
      home: StoryPage(),
    );
  }
}


StoryBrain storyBrain=StoryBrain();

class StoryPage extends StatefulWidget {
  _StoryPageState createState() => _StoryPageState();
}

class _StoryPageState extends State<StoryPage> {
  List<String> messages = [
    "آفرین! انتخاب عالی",
    "عالی بود! ادامه بده",
    "تو خیلی باهوشی",
    "انتخابت فوق‌العاده بود",
    "دمت گرم! خیلی خوب پیش رفتی",
    "احسنت! همینطور ادامه بده",
    "چه انتخاب خوبی کردی",
    "تو واقعاً فوق‌العاده‌ای",
    "آفرین قهرمان!",
    "انتخابت دقیق و هوشمندانه بود",
  ];
  String getMessage(){
    return messages[Random().nextInt(messages.length)];
  }
  _onAlertButtonPressed(context) {
    Alert(
      context: context,


      content: Column(children: [
        Text( getMessage() ,style: TextStyle(fontFamily: 'zarghan',fontSize: 25,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
        Text( "اگر‌ میخواهید نظرت را عوض بکنی روی دکمه فشار بده",textDirection: TextDirection.rtl,textAlign: TextAlign.center,style: TextStyle(fontFamily: 'Mj_Tunisia',fontSize: 12),),

      ],),

      buttons: [

        DialogButton(
          color: Color(0xFFa9fbb2),
          child: Text(
            "دوباره امتحان کنید !",
            textDirection: TextDirection.rtl,
            style: GoogleFonts.oswald(color: Colors.black, fontSize: 15,fontWeight: FontWeight.bold
            ),
          ),
          onPressed: () {
            Navigator.pop(context);
            setState(() {
              storyBrain.restart();
            });
          },
        ),
      ],
    ).show();}
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(

        decoration: BoxDecoration(
          gradient: LinearGradient(colors:[Color(0XFFa9fbb2),Color(0xFFc4c7c4)], ),
        ),



        padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
        constraints: BoxConstraints.expand(),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Expanded(
                flex: 13,
                child: Center(
                  child: Text(

                    storyBrain.getStory(),
                    textDirection: TextDirection.rtl,


                    style: TextStyle(
                      fontFamily: 'Mj_Tunisia',
                      color: Colors.black,
                      fontSize: 22.0,
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Visibility(
                  visible: storyBrain.buttonShouldBeVisible(),
                  child: TextButton(
                    onPressed: () {
                      setState(() {
                        storyBrain.nextStory(1);

                      });
                      if(storyBrain.isFinished()){
                        _onAlertButtonPressed(context);

                      }






                    },
                    style: TextButton.styleFrom(
                        backgroundColor: Colors.white,

                        shape:RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22)
                        )
                    ),
                    child: Text(

                      storyBrain.getChoice1(),
                      textDirection: TextDirection.rtl,



                      style: TextStyle(
                        fontFamily: "Mj_Tunisia",
                        color: Colors.black,
                        fontSize: 20.0,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              Expanded(
                  flex: 2,




                  child: Visibility(
                    visible: storyBrain.buttonShouldBeVisible(),
                    child:TextButton(
                      onPressed: () {
                        setState(() {
                          storyBrain.nextStory(2);

                        });
                        if(storyBrain.isFinished()) {
                          _onAlertButtonPressed(context);
                        }

                      },
                      style: TextButton.styleFrom(
                          backgroundColor: Colors.white,

                          shape:RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(22)
                          )
                      ),
                      child: Text(

                        storyBrain.getChoice2(),
                        textDirection: TextDirection.rtl,


                        style: TextStyle(
                          fontFamily: "Mj_Tunisia",
                          color: Colors.black,
                          fontSize: 20.0,
                        ),
                      ),
                    ),
                  )
              ),
            ],
          ),
        ),
      ),
    );
  }
}

