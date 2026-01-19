import 'package:flutter/material.dart';

Color dan = Color.fromARGB(255, 125, 146, 184);

class likePage extends StatefulWidget {
  @override
  State<likePage> createState() => like();
}

class like extends State<likePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: dan,
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Text('这里是喜欢'),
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
