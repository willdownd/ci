import 'package:flutter/material.dart';
import '../constant.dart';
import 'NewPostScreen.dart';

class Dynamic {
  String userName;
  String avatarUrl;
  String imageUrl;
  String content;
  int likes;
  int comments;

  Dynamic(this.userName, this.avatarUrl, this.content, this.likes,
      this.comments, this.imageUrl);
}

class MessageDynamicPage extends StatefulWidget {
  @override
  _MessageDynamicPageState createState() => _MessageDynamicPageState();
}

class _MessageDynamicPageState extends State<MessageDynamicPage> {
  List<Dynamic> dynamicList = [
    Dynamic(
        "User 1",
        "https://pic2.zhimg.com/80/v2-4dbd9490f32cfe8fcc8a379a97593d69_720w.webp",
        "有种瓷器叫中国，千年瓷都见证中华工业文明传承，（景德镇陶瓷文化之旅）",
        10,
        5,
        "https://tse3-mm.cn.bing.net/th/id/OIP-C.KG2X0ETOjjG6FujzoSDstwHaE8?w=294&h=196&c=7&r=0&o=5&pid=1.7"),
    Dynamic(
        "User 2",
        "https://pic1.zhimg.com/80/v2-696aa24d657a963dfecedfc9f25b6a24_720w.webp",
        "入手一套青花汉服",
        20,
        15,
        "https://pics0.baidu.com/feed/bba1cd11728b47102c6ffb15d5392af5fe0323a2.jpeg@f_auto?token=a0a7365d32bc3e7b8214ee683588f2ac"),

    Dynamic(
        "User 2",
        "https://pic2.zhimg.com/80/v2-97de4a6d4184b811acd068eb5c652f25_720w.webp",
        "今天去看中国陶瓷艺术展了，有好多好看的瓷器。",
        30,
        15,
        "https://tse2-mm.cn.bing.net/th/id/OIP-C.tlP_8ru7aTx1KF3lZKRBAAHaDt?w=299&h=174&c=7&r=0&o=5&pid=1.7"),

    // 添加更多动态内容
  ];

  void likeDynamic(int index) {
    setState(() {
      dynamicList[index].likes++;
    });
  }

  void commentDynamic(int index) {
    setState(() {
      dynamicList[index].comments++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 0),
        child: ListView.builder(
          itemCount: dynamicList.length,
          itemBuilder: (context, index) {
            return Card(
              margin: EdgeInsets.all(8.0),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundImage:
                              NetworkImage(dynamicList[index].avatarUrl),
                        ),
                        SizedBox(width: 8.0),
                        Text(dynamicList[index].userName,
                            style: TextStyle(fontSize: 18.0)),
                      ],
                    ),
                    SizedBox(height: 8.0),
                    Text(dynamicList[index].content,
                        style: TextStyle(fontSize: 18.0)),
                    SizedBox(height: 8.0),
                    Image.network(
                      dynamicList[index].imageUrl,
                      width: double.infinity,
                      height: 200.0,
                      fit: BoxFit.cover,
                    ),
                    SizedBox(height: 8.0),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.thumb_up),
                          onPressed: () {
                            likeDynamic(index);
                          },
                        ),
                        Text("Likes: ${dynamicList[index].likes}"),
                        SizedBox(width: 16.0),
                        IconButton(
                          icon: Icon(Icons.comment),
                          onPressed: () {
                            commentDynamic(index);
                          },
                        ),
                        Text("Comments: ${dynamicList[index].comments}"),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => NewPostScreen()));
          // 在这里添加浮动按钮被点击时的逻辑
        },
        child: Icon(Icons.add), // 你可以使用不同的图标
      ),
    );
  }
}
