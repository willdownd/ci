import 'package:flutter/material.dart';

class TestPage extends StatelessWidget {
  void _showCustomBottomSheet(BuildContext context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return Stack(
            children: <Widget>[
              Container(
                height: 30.0,
                width: double.infinity,
                color: Colors.black54,
              ),
              Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    )),
              ),
              Container(
                child: TextButton(
                  onPressed: () {},
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.only(top: 33.0, bottom: 33.0),
                    child: Text(
                      "bottomSheet的内容",
                    ),
                  ),
                ),
              ),
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("自定义底部弹窗示例"),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            _showCustomBottomSheet(context);
          },
          child: Text("显示自定义底部弹窗"),
        ),
      ),
    );
  }
}

class CustomBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      child: Column(
        children: <Widget>[
          ListTile(
            leading: Icon(Icons.share),
            title: Text("分享"),
            onTap: () {
              // 处理分享操作
              Navigator.pop(context); // 关闭底部弹窗
            },
          ),
          ListTile(
            leading: Icon(Icons.delete),
            title: Text("删除"),
            onTap: () {
              // 处理删除操作
              Navigator.pop(context); // 关闭底部弹窗
            },
          ),
          // 可以添加更多的列表项或其他小部件
        ],
      ),
    );
  }
}