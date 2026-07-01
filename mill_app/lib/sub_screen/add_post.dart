import 'package:flutter/material.dart';

class AddPost extends StatelessWidget {
  final String category;

  const AddPost({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(category),
      ),
      body: Center(
        child: Text(
          "Selected Category: $category",
        ),
      ),
    );
  }
}