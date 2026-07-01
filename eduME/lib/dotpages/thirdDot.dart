import 'package:flutter/material.dart';

class ThirdDot extends StatelessWidget {
  const ThirdDot({super.key});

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
              child: Center(
                child: Text(
                  "Explore a range of topics",
                  style: TextStyle(
                    fontSize: size.width * 0.06,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),


            Expanded(
              flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(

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
                        Container(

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
                        Container(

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
                        Container(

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


                      ],
                    ),
                  ),
                  SizedBox(height: 10,),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(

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
                        Container(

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
                        Container(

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
                        Container(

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


                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10,),

            Expanded(
              child: Text(
                "Perfect homemade pasta, or write a novel... \nAll with access to 100+ classes.",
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
                  buildDot(false),
                  buildDot(true),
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
                      Navigator.pushNamed(context,'/loginScreen');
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