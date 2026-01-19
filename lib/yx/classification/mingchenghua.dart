import 'package:flutter/material.dart';

// ignore: camel_case_types
class mingchenghua extends StatefulWidget {
  @override
  _mingchenghuaState createState() => _mingchenghuaState();
}

class _mingchenghuaState extends State<mingchenghua> {
  String selectedFilter = "All";

  void applyFilter(String filter) {
    setState(() {
      selectedFilter = filter;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('左侧筛选器示例'),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                '筛选器',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              title: Text('全部'),
              onTap: () {
                applyFilter('All');
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('最新'),
              onTap: () {
                applyFilter('最新');
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('热门'),
              onTap: () {
                applyFilter('热门');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              '当前筛选器：$selectedFilter',
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}