import 'package:flutter/material.dart';

// ignore: camel_case_types
class yuan extends StatelessWidget {
  const yuan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("New route"),
      ),
      body: const Center(
        child: Text("This is new route"),
      ),
    );
  }
}
