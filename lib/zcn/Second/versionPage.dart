import 'package:flutter/material.dart';

Color dan = Color.fromARGB(255, 125, 146, 184);

class versionPage extends StatefulWidget {
  @override
  State<versionPage> createState() => version();
}

class version extends State<versionPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '版本信息',
        ),
        centerTitle: true,
        backgroundColor: dan,
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            SizedBox(
              height: 30,
            ),
            Container(
              width: 100,
              height: 100,
              child: Image.asset('assets/zcn/image/tubiao.png'),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              child: Text(
                '瓷艺',
                style: TextStyle(fontSize: 40, color: Colors.black),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Container(
              height: 80,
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
                  Padding(
                    padding: EdgeInsets.fromLTRB(25, 0, 0, 0),
                    child: Container(
                      child: Text(
                        '版本',
                        style: TextStyle(fontSize: 25, color: Colors.black),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(220, 0, 0, 0),
                    child: Container(
                      child: Text(
                        '1.0',
                        style: TextStyle(fontSize: 25, color: Colors.black),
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
            GestureDetector(
              onTap: () {
                final snackBar = SnackBar(
                  content: Text('已经是最新版本！'),
                  duration: Duration(seconds: 2),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              },
              child: Container(
                height: 80,
                width: (MediaQuery.of(context).size.width) - 20,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                  ),
                  color: Color.fromARGB(200, 248, 248, 255),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(25, 0, 0, 0),
                      child: Container(
                        child: Text(
                          '版本更新',
                          style: TextStyle(fontSize: 25, color: Colors.black),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(40, 0, 0, 0),
                      child: Container(
                        child: Text(
                          '当前已是最新版本',
                          style: TextStyle(fontSize: 25, color: Colors.black),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Container(
              child: Text(
                '最后同步时间：2023/10/11 18:00',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                ),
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
