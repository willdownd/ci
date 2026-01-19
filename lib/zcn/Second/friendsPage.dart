import 'package:flutter/material.dart';

Color dan = Color.fromARGB(255, 125, 146, 184);

class friendsPage extends StatefulWidget {
  @override
  State<friendsPage> createState() => friends();
}

class friends extends State<friendsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: dan,
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Text('这里是关注'),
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
