import 'package:flutter/material.dart';

Color dan = Color.fromARGB(255, 125, 146, 184);

class centerPage extends StatefulWidget {
  @override
  State<centerPage> createState() => center();
}

class center extends State<centerPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Color.fromARGB(200, 248, 248, 255),
        title: Text('个人中心'),
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.fromLTRB(0, 0, 15, 0),
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                child: Text(
                  '保存',
                  style: TextStyle(fontSize: 20, color: dan),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: ListView(
          children: [
            Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Color.fromARGB(200, 248, 248, 255),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    height: 130,
                    width: MediaQuery.of(context).size.width,
                    child: Stack(
                      children: [
                        Positioned(
                          top: (130 - 100) / 2,
                          left: (MediaQuery.of(context).size.width - 100) / 2,
                          child: Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: NetworkImage(
                                  'https://img2.baidu.com/it/u=1622608871,4090548653&fm=253&fmt=auto&app=138&f=JPEG?w=500&h=500',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  //昵称
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    child: Row(
                      children: [
                        Text(
                          '昵称：',
                          style: TextStyle(fontSize: 15),
                        ),
                        Expanded(
                          child: TextField(
                            decoration:
                                InputDecoration(border: InputBorder.none),
                            onChanged: (value) {},
                          ),
                        ),
                      ],
                    ),
                  ),
                  //账号
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    child: Row(
                      children: [
                        Text(
                          '账号：',
                          style: TextStyle(fontSize: 15),
                        ),
                        Expanded(
                          child: TextField(
                            decoration:
                                InputDecoration(border: InputBorder.none),
                            onChanged: (value) {},
                          ),
                        ),
                      ],
                    ),
                  ),
                  //性别
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    child: Row(
                      children: [
                        Text(
                          '性别：',
                          style: TextStyle(fontSize: 15),
                        ),
                        Expanded(
                          child: TextField(
                            decoration:
                                InputDecoration(border: InputBorder.none),
                            onChanged: (value) {},
                          ),
                        ),
                      ],
                    ),
                  ),
                  //年龄
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    child: Row(
                      children: [
                        Text(
                          '年龄：',
                          style: TextStyle(fontSize: 15),
                        ),
                        Expanded(
                          child: TextField(
                            decoration:
                                InputDecoration(border: InputBorder.none),
                            onChanged: (value) {},
                          ),
                        ),
                      ],
                    ),
                  ),
                  //兴趣
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    child: Row(
                      children: [
                        Text(
                          '兴趣：',
                          style: TextStyle(fontSize: 15),
                        ),
                        Expanded(
                          child: TextField(
                            decoration:
                                InputDecoration(border: InputBorder.none),
                            onChanged: (value) {},
                          ),
                        ),
                      ],
                    ),
                  ),
                  //地址
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    child: Row(
                      children: [
                        Text(
                          '地址：',
                          style: TextStyle(fontSize: 15),
                        ),
                        Expanded(
                          child: TextField(
                            decoration:
                                InputDecoration(border: InputBorder.none),
                            onChanged: (value) {},
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
