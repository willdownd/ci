import 'package:flutter/material.dart';

class ThirdScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    Color dan = Color.fromARGB(255, 125, 146, 184);

    return Stack(
      children: [
        Positioned(
            top: screenHeight / 6,
            left: 40,
            right: 40,
            child: Center(
              child: Container(
                width: 300,
                height: 300,
                child: Image.network(
                  'https://img.dpm.org.cn/Uploads/Picture/dc/24212[1024].jpg',
                  // 替换为你的图片路径
                  fit: BoxFit.fill,
                ),
              ),
            )),

        // 撑满屏幕的图片

        // 点击图片后触发底部弹框
        GestureDetector(
          onTap: () {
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
                        height: 700,
                        // 底部弹框内容
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                IconButton(
                                  icon: Icon(Icons.download),
                                  onPressed: () {
                                    // 处理下载图片的逻辑
                                    Navigator.pop(context);
                                  },
                                ),
                                IconButton(
                                  icon: Icon(Icons.thumb_up),
                                  onPressed: () {
                                    // 处理点赞的逻辑 Navigator.pop(context); }, ), IconButton( icon: Icon(Icons.repeat), onPressed: () { // 处理转发的逻辑
                                    Navigator.pop(context);
                                  },
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        '天蓝釉双龙耳瓶',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium!
                                            .copyWith(
                                            color: Colors.black,
                                            fontSize: 23.0,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Align(
                                        alignment: Alignment.centerLeft,
                                        child: Column(children: [
                                          Row(children: [
                                            Container(
                                              child: Text(
                                                '清代文物',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium!
                                                    .copyWith(
                                                    color: Color.fromARGB(
                                                        81, 108, 70, 11),
                                                    fontSize: 13.0,
                                                    fontWeight:
                                                    FontWeight.w600),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 20,
                                            ),
                                            Container(
                                              child: Text(
                                                '清雍正天蓝釉双龙耳瓶，现藏北京故宫博物院。',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium!
                                                    .copyWith(
                                                    color: Color.fromARGB(
                                                        81, 108, 70, 11),
                                                    fontSize: 13.0,
                                                    fontWeight:
                                                    FontWeight.w600),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                          ])
                                        ])),
                                  ]),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Container(
                                child: Column(
                                  children: [
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Container(
                                        child: Text("简介"),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Container(
                                      child: Text(
                                        '瓶洗口，细颈，溜肩，肩以下渐收敛，圈足。通体施天蓝色釉，凸起数道弦纹，两侧口、肩之间对称置龙形柄，肩部有八组椭圆形模印贴花装饰。外底署青花篆体“大清雍正年制”六字三行款。此瓶造型仿自唐代白釉或三彩双龙耳瓶。雍正天蓝釉瓷器的烧造在康熙的基础上有了进一步的发展，形成深浅不一的两种釉色，深若雨后晴空，淡趋月白。另外，康熙朝的天蓝釉瓷器多为小件文房用具，而雍正时出现行体较大的天蓝釉瓷器，如罐、瓶、缸、花盆等。',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium!
                                            .copyWith(
                                            color:
                                            Color.fromARGB(81, 108, 70, 11),
                                            fontSize: 13.0,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    )
                                  ],
                                )),
                          ],
                        ),
                      ),
                    ],
                  );
                });
          },
          child: Container(
            width: double.infinity,
            height: double.infinity, color: Colors.transparent,
            // 透明的点击区域
          ),
        ),
      ],
    );
  }
}
