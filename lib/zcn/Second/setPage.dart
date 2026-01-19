import 'package:ci/zcn/Second/aboutusPage.dart';
import 'package:ci/zcn/Second/versionPage.dart';
import 'package:flutter/material.dart';

Color dan = Color.fromARGB(255, 125, 146, 184);

class setPage extends StatefulWidget {
  @override
  State<setPage> createState() => Set();
}

class Set extends State<setPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: dan,
        title: Text('设置'),
        centerTitle: true,
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: ListView(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(10, 10, 10, 0),
              child: Container(
                height: 25,
                width: MediaQuery.of(context).size.width,
                child: Text(
                  '账号',
                  style: TextStyle(fontSize: 16, color: dan),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
              child: Container(
                child: Column(
                  children: [
                    Container(
                      height: 21,
                      width: MediaQuery.of(context).size.width,
                      child: Text(
                        '账号与安全',
                        style: TextStyle(fontSize: 20, color: Colors.black),
                      ),
                    ),
                    Container(
                      height: 25,
                      width: MediaQuery.of(context).size.width,
                      child: Text(
                        '安全中心',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(10, 10, 10, 0),
              child: Container(
                height: 25,
                width: MediaQuery.of(context).size.width,
                child: Text(
                  '版本',
                  style: TextStyle(fontSize: 16, color: dan),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(10, 0, 10, 5),
              child: GestureDetector(
                onTap: () {
                  final snackBar = SnackBar(
                    content: Text('已经是最新版本！'),
                    duration: Duration(seconds: 2),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                },
                child: Container(
                  child: Column(
                    children: [
                      Container(
                        height: 21,
                        width: MediaQuery.of(context).size.width,
                        child: Text(
                          '检查新版本',
                          style: TextStyle(fontSize: 20, color: Colors.black),
                        ),
                      ),
                      Container(
                        height: 22,
                        width: MediaQuery.of(context).size.width,
                        child: Text(
                          '已为最新版本',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Divider(
              color: Colors.grey,
              height: 1,
              thickness: 1,
              indent: 5,
              endIndent: 5,
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(10, 5, 10, 0),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return versionPage();
                      },
                    ),
                  );
                },
                child: Container(
                  height: 30,
                  width: MediaQuery.of(context).size.width,
                  child: Text(
                    '版本信息',
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(10, 10, 10, 0),
              child: Container(
                height: 23,
                width: MediaQuery.of(context).size.width,
                child: Text(
                  '其他',
                  style: TextStyle(fontSize: 16, color: dan),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(10, 5, 10, 5),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return aboutusPage();
                      },
                    ),
                  );
                },
                child: Container(
                  height: 30,
                  width: MediaQuery.of(context).size.width,
                  child: Text(
                    '关于我们',
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),
                ),
              ),
            ),
            Divider(
              color: Colors.grey,
              height: 1,
              thickness: 1,
              indent: 5,
              endIndent: 5,
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(10, 10, 10, 5),
              child: Container(
                height: 30,
                width: MediaQuery.of(context).size.width,
                child: Text(
                  '帮助',
                  style: TextStyle(fontSize: 20, color: Colors.black),
                ),
              ),
            ),
            Divider(
              color: Colors.grey,
              height: 1,
              thickness: 1,
              indent: 5,
              endIndent: 5,
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(10, 10, 10, 8),
              child: Container(
                height: 30,
                width: MediaQuery.of(context).size.width,
                child: Text(
                  '退出登录',
                  style: TextStyle(fontSize: 20, color: Colors.black),
                ),
              ),
            ),
            Divider(
              color: Colors.grey,
              height: 1,
              thickness: 1,
              indent: 5,
              endIndent: 5,
            ),
          ],
        ),
        decoration: BoxDecoration(
          color: Color.fromARGB(200, 248, 248, 255),
        ),
      ),
    );
  }
}
