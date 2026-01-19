import 'package:flutter/material.dart';

import '../home_page.dart';

// ignore: camel_case_types

class tang extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;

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
                  'https://img.dpm.org.cn/Uploads/Picture/dc/14024[1024].jpg',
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
                                  icon: Icon(Icons.arrow_back),
                                  onPressed: () {
                                    // 处理下载图片的逻辑
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => HomePage()));
                                  },
                                ),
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
                                        '邢窑白釉壶',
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
                                                '唐代文物',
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
                                                '现藏北京故宫博物院。',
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
                                    '邢窑白釉壶，唐，口径7.5厘米，足径7厘米，高17.5厘米。壶敞口，长圆腹，平底，小短流，颈与腹部有曲柄相连。通体施白釉，外部施釉不到底。此件器物造型端庄规整，釉色洁白莹润，属邢窑白瓷中的细白瓷，体现出唐代邢窑白瓷“似雪类银”的素雅与优美。',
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
