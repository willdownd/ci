import 'package:ci/yx/search/SearchBar.dart';
import 'package:ci/yx/message/community.dart';
import 'package:ci/yx/news/news.dart';
import 'package:flutter/material.dart';
import 'package:ci/yx/Swiper/FirstScreen.dart';
import 'package:ci/yx/Swiper/SecondScreen.dart';
import 'package:ci/yx/Swiper/ThirdScreen.dart';
import 'package:ci/yx/classification/mingchenghua.dart';
import 'package:ci/yx/classification/minghongwu.dart';
import 'package:ci/yx/classification/mingyongxuan.dart';
import 'package:ci/yx/classification/qingkangxi.dart';
import 'package:ci/yx/classification/qingqianlong.dart';
import 'package:ci/yx/classification/qingyongzheng.dart';
import 'package:ci/yx/classification/song.dart';
import 'package:ci/yx/classification/tang.dart';
import 'package:ci/yx/classification/yuan.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/widgets.dart';

class homePage extends StatefulWidget {
  const homePage({super.key});

  @override
  State<homePage> createState() => home();
}

class home extends State<homePage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        "tang": (context) =>  tang(),
        "song": (context) => const song(),
        "yuan": (context) => const yuan(),
        "minghongwu": (context) => const minghongwu(),
        "mingyongxuan": (context) => const mingyongxuan(),
        "mingchenghua": (context) =>  mingchenghua(),
        "qingkangxi": (context) => const qingkangxi(),
        "qingqianlong": (context) => const qingqianlong(),
        "qingyongzheng": (context) => const qingyongzheng(),
      },
      debugShowCheckedModeBanner: false,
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    'Hello',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge!
                        .copyWith(color: Colors.black26, fontSize: 17),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    'china User',
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: Colors.black,
                        fontSize: 23.0,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              )),
          actions: [
            //导航栏右侧菜单
            IconButton(
                icon: const Icon(
                  IconData(0xe8b9, fontFamily: "speaking"),
                  color: Colors.black,
                ),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return MessagePage();
                  }));
                }),
          ],
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(80),
            child: SearchBar(),
          ),
        ),
        body: ListView(
          children: [
            Container(
              padding: const EdgeInsets.only(left: 10),
              height: 30,
              child: Text(
                '制作工序',
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: Colors.black,
                    fontSize: 18.0,
                    fontWeight: FontWeight.w600),
              ),
            ),
            SizedBox(
              height:210,
              child: Swiper(),
            ),
            Container(
              height: 30,
              padding: const EdgeInsets.only(left: 10),
              child: Text(
                '分类精选',
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: Colors.black,
                    fontSize: 18.0,
                    fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(
              height: 180,
              child: HorizontalButtonList(),
            ),
            Container(
              padding: const EdgeInsets.only(left: 10),
              height: 30,
              child: Text(
                '知识科普',
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: Colors.black,
                    fontSize: 18.0,
                    fontWeight: FontWeight.w600),
              ),
            ),
            Container(
              height: MediaQuery.of(context).size.height,
              width: 400,
              child: const RecommendPage(),
            ),
          ],
        ),
      ),
    );
  }
}

class Swiper extends StatelessWidget {
  final List<String> imageList = [
    'assets/1.jpg',
    'assets/2.jpg',
    'assets/3.jpg',
    'assets/4.jpg',
    'assets/5.jpg',
    'assets/6.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          height: 210,
          padding: const EdgeInsets.all(10),
          child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: CarouselSlider.builder(
                itemCount: imageList.length,
                itemBuilder: (BuildContext context, int index, int) {
                  return GestureDetector(
                    onTap: () {
                      if (index == 0) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => FirstScreen()));
                      } else if (index == 1) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => SecondScreen()));
                      } else if (index == 2) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => ThirdScreen()));
                      }

                      // 处理点击事件，可以在此处实现跳转逻辑
                      print('Image $index clicked');
                      // 在这里添加跳转代码
                      // 例如，可以使用Navigator.push进行页面跳转
                    },
                    child: Image.asset(
                      imageList[index],
                      fit: BoxFit.fill,
                      width: MediaQuery.of(context).size.width,
                    ),
                  );
                },
                options: CarouselOptions(
                  height: 230.0,
                  autoPlay: false,
                  enlargeCenterPage: true,
                  aspectRatio: 16 / 10,
                  autoPlayInterval: Duration(seconds: 2),
                  autoPlayAnimationDuration: Duration(milliseconds: 800),
                  autoPlayCurve: Curves.fastOutSlowIn,
                  enableInfiniteScroll: false,
                  viewportFraction: 0.9,
                ),
              ))),
    );
  }
}


class HorizontalButtonList extends StatefulWidget {
  const HorizontalButtonList({super.key});

  @override
  _HorizontalButtonListState createState() => _HorizontalButtonListState();
}

class _HorizontalButtonListState extends State<HorizontalButtonList> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      scrollDirection: Axis.horizontal,
      children: [
        SizedBox(
          height: 150,
          child: Column(
            children: [
              //Text('唐'),
              buildButton(' ', 'assets/tang.jpg', () {
                Navigator.pushNamed(context, "tang");
              }),
            ],
          ),
        ),
        SizedBox(
          height: 150,
          child: Column(
            children: [
              // Text('明青花'),
              buildButton(' ', 'assets/song.jpg', () {
                Navigator.pushNamed(context, "song");
              }),
            ],
          ),
        ),
        SizedBox(
          height: 150,
          child: Column(
            children: [
              // Text('永宣青花'),
              buildButton(' ', 'assets/yuan.jpg', () {
                Navigator.pushNamed(context, "yuan");
              }),
            ],
          ),
        ),
        SizedBox(
          height: 150,
          child: Column(
            children: [
              // Text('Button 4'),
              buildButton(' ', 'assets/minghongwu.jpg', () {
                Navigator.pushNamed(context, "minghongwu");
              }),
            ],
          ),
        ),
        SizedBox(
          height: 150,
          child: Column(
            children: [
              //  Text('Button 4'),
              buildButton(' ', 'assets/mingyongxuan.jpg', () {
                Navigator.pushNamed(context, "mingyongxuan");
              }),
            ],
          ),
        ),
        SizedBox(
          height: 150,
          child: Column(
            children: [
              //Text('Button 4'),
              buildButton(' ', 'assets/mingchenghua.jpg', () {
                Navigator.pushNamed(context, "mingchenghua");
              }),
            ],
          ),
        ),
        SizedBox(
          height: 150,
          child: Column(
            children: [
              //Text('Button 4'),
              buildButton(' ', 'assets/qingkangxi.jpg', () {
                Navigator.pushNamed(context, "qingkangxi");
              }),
            ],
          ),
        ),
        SizedBox(
          height: 150,
          child: Column(
            children: [
              //Text('Button 4'),
              buildButton(' ', 'assets/qingyongzheng.jpg', () {
                Navigator.pushNamed(context, "qingyongzheng");
              }),
            ],
          ),
        ),
        SizedBox(
          height: 150,
          child: Column(
            children: [
              //Text('Button 4'),
              buildButton(' ', 'assets/qingqianlong.jpg', () {
                Navigator.pushNamed(context, "qingqianlong");
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildButton(
      String text, String backgroundImage, VoidCallback onPressd) {
    return GestureDetector(
        onTap: onPressd,
        child: Container(
          margin: const EdgeInsets.all(10.0),
          width: 130,
          height: 140,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30.0),
            image: DecorationImage(
              image: AssetImage(backgroundImage),
              fit: BoxFit.fill,
            ),
          ),
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ));
  }
}
