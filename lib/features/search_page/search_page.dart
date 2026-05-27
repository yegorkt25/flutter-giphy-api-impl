import 'package:flutter/material.dart';

class SecondTabPage extends StatelessWidget {
  const SecondTabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(16),
        ),

        child: const TextField(
          decoration: InputDecoration(
            hintText: 'Search',

            prefixIcon: Icon(Icons.search),

            border: InputBorder.none,

            contentPadding: EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    );
  }
}
