import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  @override
  SearchPageState createState() => SearchPageState();
}

class SearchPageState extends State<SearchPage> {
  Widget searchInput() {
    return Container(
      height: 40,
      decoration: new BoxDecoration(
//背景
        color: Colors.white,
        //设置四周圆角 角度 这里的角度应该为 父Container height 的一半
        borderRadius: BorderRadius.all(Radius.circular(25.0)),
        //设置四周边框
        border: new Border.all(width: 1, color: Colors.orange),
      ),
      child: Row(
        children: <Widget>[
          Container(
            child: TextButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: Icon(Icons.arrow_back, color: Colors.black),
              label: const Text(""),
            ),
            width: 60.0,
          ),
          Expanded(
            child: TextField(
              autofocus: true,
              decoration: InputDecoration.collapsed(
                  hintText: "搜索'好看的瓷器'",
                  hintStyle: TextStyle(color: Colors.black87)),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // theme: ThemeData(
      //   brightness: Brightness.light,
      //   colorSchemeSeed: const Color.fromARGB(95, 246, 50, 50),
      //   useMaterial3: true,
      // ),
        debugShowCheckedModeBanner: false,
        // theme: GlobalConfig.themeData,
        home: Scaffold(
            appBar: AppBar(
              elevation: 0,
              flexibleSpace: Container(
                padding: const EdgeInsets.all(40),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: [
                    Color.fromARGB(255, 86, 201, 250),
                    Colors.white,
                  ], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                ),
              ),
              title: searchInput(),
            ),
            body: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  Container(
                    margin: const EdgeInsets.only(
                        top: 16.0, left: 16.0, bottom: 16.0),
                    alignment: Alignment.topLeft,
                    child: const Text("热门搜索",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16.0)),
                  ),
                  Row(
                    children: <Widget>[
                      Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(25.0)),
                        ),
                        width: 90,
                        height: 40,
                        margin: const EdgeInsets.only(left: 16.0, bottom: 16.0),
                        alignment: Alignment.topLeft,
                        child: Chip(
                            label: TextButton(
                                onPressed: () {},
                                child: Text(
                                  "青花瓷",
                                  style: TextStyle(color: Colors.white),
                                )),
                            backgroundColor: Color.fromARGB(111, 163, 58, 58)),
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(25.0)),
                        ),
                        width: 90,
                        height: 40,
                        margin: const EdgeInsets.only(left: 16.0, bottom: 16.0),
                        alignment: Alignment.topLeft,
                        child: Chip(
                            label: TextButton(
                                onPressed: () {},
                                child: Text(
                                  "宋瓷",
                                  style: TextStyle(color: Colors.white),
                                )),
                            backgroundColor: Color.fromARGB(111, 231, 105, 8)),
                      ),
                    ],
                  ),
                  Row(
                    children: <Widget>[
                      Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(25.0)),
                        ),
                        width: 90,
                        height: 40,
                        margin: const EdgeInsets.only(left: 16.0, bottom: 16.0),
                        alignment: Alignment.topLeft,
                        child: Chip(
                            label: TextButton(
                                onPressed: () {},
                                child: Text(
                                  "颜色釉瓷",
                                  style: TextStyle(color: Colors.white),
                                )),
                            backgroundColor: Color.fromARGB(116, 30, 8, 231)),
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(25.0)),
                        ),
                        width: 90,
                        height: 40,
                        margin: const EdgeInsets.only(left: 16.0, bottom: 16.0),
                        alignment: Alignment.topLeft,
                        child: Chip(
                            label: TextButton(
                                onPressed: () {},
                                child: Text(
                                  "钧窑瓷器",
                                  style: TextStyle(color: Colors.white),
                                )),
                            backgroundColor: Color.fromARGB(111, 174, 212, 34)),
                      ),
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 16.0, bottom: 16.0),
                    alignment: Alignment.topLeft,
                    child: const Text("搜索历史",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16.0)),
                  ),
                  Container(
                    margin: const EdgeInsets.only(
                        left: 16.0, right: 16.0, bottom: 10.0),
                    padding: const EdgeInsets.only(bottom: 10.0),
                    decoration: BoxDecoration(
                        border: BorderDirectional(
                            bottom: BorderSide(color: Colors.white))),
                    child: Row(
                      children: <Widget>[
                        Container(
                          margin: const EdgeInsets.only(right: 12.0),
                          child: Icon(Icons.access_time,
                              color: Colors.black87, size: 16.0),
                        ),
                        Expanded(
                          child: Container(
                            child: Text(
                              "钧窑瓷器",
                              style: TextStyle(
                                  color: Colors.black87, fontSize: 14.0),
                            ),
                          ),
                        ),
                        Icon(Icons.clear, color: Colors.black87, size: 16.0)
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(
                        left: 16.0, right: 16.0, bottom: 10.0),
                    padding: const EdgeInsets.only(bottom: 10.0),
                    decoration: BoxDecoration(
                        border: BorderDirectional(
                            bottom: BorderSide(color: Colors.white))),
                    child: Row(
                      children: <Widget>[
                        Container(
                          margin: const EdgeInsets.only(right: 12.0),
                          child: Icon(Icons.access_time,
                              color: Colors.black87, size: 16.0),
                        ),
                        Expanded(
                          child: Container(
                            child: Text(
                              "十大名瓷介绍",
                              style: TextStyle(
                                  color: Colors.black87, fontSize: 14.0),
                            ),
                          ),
                        ),
                        Container(
                          child: Icon(Icons.clear,
                              color: Colors.black87, size: 16.0),
                        )
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(
                        left: 16.0, right: 16.0, bottom: 10.0),
                    padding: const EdgeInsets.only(bottom: 10.0),
                    decoration: BoxDecoration(
                        border: BorderDirectional(
                            bottom: BorderSide(color: Colors.white))),
                    child: Row(
                      children: <Widget>[
                        Container(
                          margin: const EdgeInsets.only(right: 12.0),
                          child: Icon(Icons.access_time,
                              color: Colors.black87, size: 16.0),
                        ),
                        Expanded(
                          child: Container(
                            child: Text(
                              "瓷器的分类",
                              style: TextStyle(
                                  color: Colors.black87, fontSize: 14.0),
                            ),
                          ),
                        ),
                        Container(
                          child: Icon(Icons.clear,
                              color: Colors.black87, size: 16.0),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            )));
  }
}
