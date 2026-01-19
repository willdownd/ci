import 'package:flutter/material.dart';

Color dan = Color.fromARGB(255, 125, 146, 184);

class walletPage extends StatefulWidget {
  @override
  State<walletPage> createState() => wallet();
}

class wallet extends State<walletPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: dan,
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Text('这里是钱包'),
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
