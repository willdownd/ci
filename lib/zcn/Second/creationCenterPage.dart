import 'package:flutter/material.dart';

Color dan = Color.fromARGB(255, 125, 146, 184);

class creationCenterPage extends StatefulWidget {
  @override
  State<creationCenterPage> createState() => creationCenter();
}

class creationCenter extends State<creationCenterPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: dan,
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Text('这里是创作中心'),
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
