import 'package:flutter/material.dart';

Color dan = Color.fromARGB(255, 125, 146, 184);

class sharePage extends StatefulWidget {
  @override
  State<sharePage> createState() => share();
}

class share extends State<sharePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: dan,
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Text('这里是分享'),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [dan, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
      ),
    );
  }
}
