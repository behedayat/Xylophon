import 'package:flutter/material.dart';

class SecondDot extends StatelessWidget {
  const SecondDot({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: Container()),

            Expanded(
              child: Text(
                "Download and watch anytime",
                style: TextStyle(
                  fontSize: size.width * 0.06,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),


            Expanded(
              flex: 5,
              child: Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(
                  horizontal: size.width * 0.05,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    "assets/images/girl.jpg",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            SizedBox(height: 10,),

            Expanded(
              child: Text(
                "Download up to 10 digestible lessons that you \ncan watch offline and at any time.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: size.width * 0.04,
                  color: Colors.grey,
                ),
              ),
            ),




            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  buildDot(false),
                  buildDot(true),
                  buildDot(false),
                ],
              ),
            ),



            Expanded(
              child: SizedBox(
                width: double.infinity,
                height: size.height * 0.07,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context,'/thirdDot');
                    },
                    child: Text(
                      "Skip",
                      style: TextStyle(
                        fontSize: size.width * 0.045,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(child: Container())
          ],
        ),
      ),
    );
  }

  Widget buildDot(bool isActive) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 10 : 8,
      height: isActive ? 10 : 8,
      decoration: BoxDecoration(
        color: isActive ? Colors.amber : Colors.grey.shade300,
        shape: BoxShape.circle,
      ),
    );
  }
}