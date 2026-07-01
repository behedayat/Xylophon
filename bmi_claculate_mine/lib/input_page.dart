import 'package:flutter/material.dart';
import 'package:bmi_claculate_mine/Constant.dart';
class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: Center(child: Text('BMI', style: TextStyle(fontSize: 30)))
        ),
        body:Column(children: [
        ),
    );
        }
}

class BMICards extends StatelessWidget {
final Color? color;
BMICards({this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,

      margin: EdgeInsets.all(15)
      ,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color:color ?? kBackAppBarColor,
      ),
    );
  }
}
