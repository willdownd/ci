import 'package:flutter/material.dart';

import '../../yx/news/detailpage.dart';

Color dan = Color.fromARGB(255, 125, 146, 184);

class collectPage extends StatefulWidget {
  @override
  State<collectPage> createState() => collect();
}

class collect extends State<collectPage> with SingleTickerProviderStateMixin {
  TabController? _tabController;
  double appBarHeight = 90.0; // 设置AppBar的高度

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this); // 设置分类数量为3
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(appBarHeight), // 调整AppBar的高度
        child: AppBar(
          backgroundColor: Colors.white,
          title: Text(
            '我的收藏',
          ),
          bottom: TabBar(
            controller: _tabController,
            tabs: [
              //创意
              Tab(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      '创意',
                      style: TextStyle(fontSize: 16.0),
                    ),
                  ),
                ),
              ),
              //商品
              Tab(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      '商品',
                      style: TextStyle(fontSize: 16.0),
                    ),
                  ),
                ),
              ),
              //文章
              Tab(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      '文章',
                      style: TextStyle(fontSize: 16.0),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
            child: Container(
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        height: 180,
                        width: 180,
                        child: Image.asset('assets/zcn/image/1.png'),
                      ),
                      Container(
                        height: 180,
                        width: 180,
                        child: Image.asset('assets/zcn/image/2.png'),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 230,
                      ),
                      Container(
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        width: 30,
                        height: 30,
                        child: ClipOval(
                          child: Image.asset('assets/zcn/image/zcn.png'),
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Container(
                        child: Text(
                          'chenan-Z',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Divider(
                    color: Colors.grey,
                    height: 1,
                    thickness: 1,
                    indent: 10,
                    endIndent: 10,
                  ),
                  SizedBox(
                    height: 1,
                  ),
                  Row(
                    children: [
                      Container(
                        height: 180,
                        width: 180,
                        child: Image.asset('assets/zcn/image/3.png'),
                      ),
                      Container(
                        height: 180,
                        width: 180,
                        child: Image.asset('assets/zcn/image/4.png'),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 230,
                      ),
                      Container(
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        width: 30,
                        height: 30,
                        child: ClipOval(
                          child: Image.asset('assets/zcn/image/yx.png'),
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Container(
                        child: Text(
                          '羊村你喜哥',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Divider(
                    color: Colors.grey,
                    height: 1,
                    thickness: 1,
                    indent: 10,
                    endIndent: 10,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
            child: Container(
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        height: 180,
                        width: 180,
                        child: Image.asset('assets/zcn/image/fushi/fs1.png'),
                      ),
                      Container(
                        height: 180,
                        width: 180,
                        child: Image.asset('assets/zcn/image/fushi/fs20.png'),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 230,
                      ),
                      Container(
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        width: 30,
                        height: 30,
                        child: ClipOval(
                          child: Image.asset('assets/zcn/image/zcn.png'),
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Container(
                        child: Text(
                          'chenan-Z',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Divider(
                    color: Colors.grey,
                    height: 1,
                    thickness: 1,
                    indent: 10,
                    endIndent: 10,
                  ),
                  SizedBox(
                    height: 1,
                  ),
                  Row(
                    children: [
                      Container(
                        height: 180,
                        width: 180,
                        child: Image.asset('assets/zcn/image/fushi/fs24.png'),
                      ),
                      Container(
                        height: 180,
                        width: 180,
                        child: Image.asset('assets/zcn/image/fushi/fs26.png'),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 230,
                      ),
                      Container(
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        width: 30,
                        height: 30,
                        child: ClipOval(
                          child: Image.asset('assets/zcn/image/yx.png'),
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Container(
                        child: Text(
                          '羊村你喜哥',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Divider(
                    color: Colors.grey,
                    height: 1,
                    thickness: 1,
                    indent: 10,
                    endIndent: 10,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
            child: Scaffold(
              body: Scrollbar(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: listData.length,
                  separatorBuilder: (context, index) {
                    return const Divider();
                  },
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        if (index == 0) {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => First()));
                        } else if (index == 1) {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Second()));
                        } else if (index == 2) {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Third()));
                        } else if (index == 3) {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Third()));
                        } else if (index == 4) {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Third()));
                        } else if (index == 5) {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Third()));
                        } else if (index == 6) {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Third()));
                        } else if (index == 7) {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Third()));
                        } else if (index == 8) {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Third()));
                        } else if (index == 9) {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Third()));
                        } else if (index == 10) {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Third()));
                        }
                        print('Image $index clicked');
                      },
                      child: ListTile(
                        title: Text(listData[index]["title"]),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 10),
                            Text(listData[index]["subtitle"],
                                style: const TextStyle(
                                    fontSize: 12, color: Colors.grey),),
                          ],
                        ),
                        trailing: Image.network(listData[index]["image"],
                            fit: BoxFit.fill, width: 120, height: 80,),
                        visualDensity: const VisualDensity(vertical: 4),
                        minVerticalPadding: 0,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

List listData = [
  {
    "title": "解码千余年青花瓷文化史，“青花的故事”特展保利艺术博物馆重磅呈现 ",
    "subtitle": "澎湃网",
    "image": "https://imagepphcloud.thepaper.cn/pph/image/201/881/851.jpg",
  },
  {
    "title": "花皙蔻“国宾级护肤礼”非遗牡丹青花瓷礼盒上市",
    "subtitle": "新众报网",
    "image":
        "https://p4.itc.cn/images01/20230927/cf891225731c48b39e1417f7f593202d.jpeg",
  },
  {
    "title": "【中国有约】泉州与德化瓷：刺桐红遇见“中国白”，海丝故事从这里起航 ",
    "subtitle": "新众报网",
    "image":
        "http://www.xinhuanet.com/shuhua/20220621/74cd14b2ac0b476298e80f22fff42fa8/2022062174cd14b2ac0b476298e80f22fff42fa8_2022062157007c0135d142c58c09f484ac35438e.jpg",
  },
  {
    "title": "用瓷器弘扬中国文化， “十七世纪的中国瓷器－青花人物篇”展览和丛书即将呈现",
    "subtitle": "腾讯网",
    "image":
        "https://cds.chinadaily.com.cn/dams/capital/image/202305/31/6476c333e4b0736d76f79029_m.jpg",
  },
  {
    "title": "道中华丨中国青花如何与世界不期而遇?  ",
    "subtitle": "网易网",
    "image":
        "https://cds.chinadaily.com.cn/dams/capital/image/202305/24/646dd88de4b0736d76f6f712_m.jpg",
  },
  {
    "title": "青花瓷｜人间至味是“青”欢",
    "subtitle": "新华网",
    "image": "http://inews.gtimg.com/newsapp_bt/0/4374812811/641",
  },
  {
    "title": "180余件元明青花器集结 “青花的故事” 特展全景再现千余年中国陶瓷辉煌史",
    "subtitle": "网易网",
    "image":
        "http://www.xinhuanet.com/shuhua/20220621/74cd14b2ac0b476298e80f22fff42fa8/2022062174cd14b2ac0b476298e80f22fff42fa8_20220621e360462cccf94fcdbf43d952e09f021e.png",
  },
  {
    "title": "收藏家付晓晓：艺术创作让古瓷片重获“新生”",
    "subtitle": "中国日报网",
    "image":
        "https://cds.chinadaily.com.cn/dams/capital/image/202309/27/651403ede4b028a39061f29e_m.jpg",
  },
];
