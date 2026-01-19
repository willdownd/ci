import 'package:flutter/material.dart';

Color dan = Color.fromARGB(255, 125, 146, 184);

class aboutusPage extends StatefulWidget {
  @override
  State<aboutusPage> createState() => aboutus();
}

class aboutus extends State<aboutusPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('关于我们'),
        centerTitle: true,
        backgroundColor: dan,
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            SizedBox(
              height: 10,
            ),
            Container(
              width: (MediaQuery.of(context).size.width) - 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
                color: Color.fromARGB(200, 248, 248, 255),
              ),
              child: Row(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    child: Image.asset(
                      'assets/zcn/image/tubiao.png',
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(10, 0, 0, 0),
                    child: Text(
                      '瓷艺',
                      style: TextStyle(fontSize: 35),
                    ),
                  ),
                ],
              ),
            ),
            Divider(
              color: Colors.grey,
              height: 1,
              thickness: 1,
              indent: 10,
              endIndent: 10,
            ),
            Container(
              height: 90,
              width: (MediaQuery.of(context).size.width) - 20,
              decoration: BoxDecoration(
                color: Color.fromARGB(200, 248, 248, 255),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(10, 0, 0, 0),
                    child: Container(
                      width: (MediaQuery.of(context).size.width) - 20,
                      child: Text(
                        '团队信息',
                        style: TextStyle(fontSize: 22, color: Colors.black),
                        textAlign: TextAlign.left,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 4,
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(10, 0, 0, 0),
                    child: Container(
                      width: (MediaQuery.of(context).size.width) - 20,
                      child: Text(
                        '河北北方学院   C508科研室',
                        style: TextStyle(fontSize: 20, color: Colors.black),
                        textAlign: TextAlign.left,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(10, 0, 0, 0),
                    child: Container(
                      width: (MediaQuery.of(context).size.width) - 20,
                      child: Text(
                        '软件信息：      版本号1.0',
                        style: TextStyle(fontSize: 20, color: Colors.black),
                        textAlign: TextAlign.left,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Divider(
              color: Colors.grey,
              height: 1,
              thickness: 1,
              indent: 10,
              endIndent: 10,
            ),
            Container(
              height: 90,
              width: (MediaQuery.of(context).size.width) - 20,
              decoration: BoxDecoration(
                color: Color.fromARGB(200, 248, 248, 255),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(10, 0, 0, 0),
                    child: Container(
                      width: (MediaQuery.of(context).size.width) - 20,
                      child: Text(
                        '联系方式',
                        style: TextStyle(fontSize: 22, color: Colors.black),
                        textAlign: TextAlign.left,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 4,
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(10, 0, 0, 0),
                    child: Container(
                      width: (MediaQuery.of(context).size.width) - 20,
                      child: Text(
                        'QQ：3320889075',
                        style: TextStyle(fontSize: 20, color: Colors.black),
                        textAlign: TextAlign.left,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(10, 0, 0, 0),
                    child: Container(
                      width: (MediaQuery.of(context).size.width) - 20,
                      child: Text(
                        '邮箱：3320889075@qq.com',
                        style: TextStyle(fontSize: 20, color: Colors.black),
                        textAlign: TextAlign.left,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Divider(
              color: Colors.grey,
              height: 1,
              thickness: 1,
              indent: 10,
              endIndent: 10,
            ),
            Container(
              height: 70,
              width: (MediaQuery.of(context).size.width) - 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
                color: Color.fromARGB(200, 248, 248, 255),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(10, 17, 0, 0),
                    child: Container(
                      width: (MediaQuery.of(context).size.width) - 20,
                      child: Text(
                        '邮编：075000',
                        style: TextStyle(fontSize: 22, color: Colors.black),
                        textAlign: TextAlign.left,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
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
