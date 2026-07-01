import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        children: [

          Container(
            height: 220,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue, Colors.indigo],
              ),
            ),
            child: const Center(
              child: Text(
                "AUTO ENGINE PROFILE",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 70),

          const CircleAvatar(
            radius: 70,
            backgroundImage: AssetImage("images/person11.jpg"),
          ),

          const SizedBox(height: 20),

          const Text(
            "Engine Owner: Benazir",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 25),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              Icon(Icons.car_repair),
              Icon(Icons.engineering),
              Icon(Icons.settings),
            ],
          ),

          const SizedBox(height: 25),

          const ListTile(
            leading: Icon(Icons.location_on),
            title: Text("Kabul Auto Market"),
          ),

          const ListTile(
            leading: Icon(Icons.build),
            title: Text("Engine Workshop Zone"),
          ),
        ],
      ),
    );
  }
}