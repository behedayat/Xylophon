import 'package:flutter/material.dart';
import 'SignUp.dart';
import 'package:MillApp/main.dart';
import 'package:MillApp/constant.dart';

void main() {
  runApp(const Profile());
}

class Profile extends StatelessWidget {
  const Profile({super.key});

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
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: const Padding(
          padding: EdgeInsets.all(8),
          child: CircleAvatar(
            radius: 17,
            backgroundImage: AssetImage("images/person11.jpg"),
          ),
        ),
        actions: const [
          Icon(Icons.group, color: Color.fromARGB(255, 67, 67, 67)),
          SizedBox(width: 20),
          Icon(Icons.search, color: Color.fromARGB(255, 67, 67, 67)),
          SizedBox(width: 20),
          Icon(Icons.person, color: Color.fromARGB(255, 67, 67, 67)),
          SizedBox(width: 20),
          Icon(Icons.notifications, color: Color.fromARGB(255, 67, 67, 67)),
          SizedBox(width: 20),
          Icon(Icons.home, color: Color.fromARGB(255, 67, 67, 67)),
          SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 15),

            /// Name Row
            Row(
              children: const [
                SizedBox(width: 10),
                Text(
                  "Benazir Hedayat",
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Icon(Icons.arrow_forward, size: 25, color: Colors.black),
                Spacer(),
                Icon(Icons.menu, color: Colors.black),
                SizedBox(width: 10),
              ],
            ),

            const SizedBox(height: 10),


            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  width: double.infinity,
                  height: 200,
                  color: Colors.blue,
                ),
                const Positioned(
                  top: 80,
                  child: CircleAvatar(
                    radius: 90,
                    backgroundColor: Color.fromARGB(255, 182, 180, 180),
                    child: CircleAvatar(
                      radius: 87,
                      backgroundImage:
                      AssetImage("images/person11.jpg"),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 100),

            const Text(
              "Benazir Hedayat (بينظیر)",
              style: TextStyle(
                  fontSize: 25, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            /// Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  color: Colors.white,
                  child: const Text(
                    "Add to Story",
                    style:
                    TextStyle(fontSize: 15, color: Colors.blue),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(10),
                  color: Colors.blue,
                  child: const Text(
                    "Edit Profile",
                    style: TextStyle(
                        fontSize: 15, color: Colors.black),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(10),
                  color: Colors.blue,
                  child: const Icon(Icons.menu,
                      color: Colors.black),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// Info Section
            const ListTile(
              leading: Icon(Icons.home),
              title: Text(
                "From Kabul, Afghanistan",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const ListTile(
              leading: Icon(Icons.location_on),
              title: Text(
                "Lives in Kabul, Afghanistan",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const ListTile(
              leading: Icon(Icons.work),
              title: Text(
                "Work in GeoTek Company",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const ListTile(
              leading: Icon(Icons.school),
              title: Text(
                "Studies in CTI (Code To Inspire)",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}