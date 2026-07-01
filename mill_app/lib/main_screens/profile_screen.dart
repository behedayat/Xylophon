import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mill_app/core/services/auth_service.dart';

class Profile extends StatefulWidget {
  static const String id = '/profile';

  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(

     body:  IconButton(
        onPressed: () {
          Navigator.pop(context);
          AuthService().signOut();
        },
        icon: const Icon(
          Icons.logout_rounded,
          color: Colors.redAccent,
        ),
      ),
    );
  }
}