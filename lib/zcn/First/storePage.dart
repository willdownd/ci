import 'package:ci/zcn/Second/goodsPage1.dart';
import 'package:ci/zcn/Second/goodsPage2.dart';
import 'package:ci/zcn/Second/goodsPage3.dart';
import 'package:flutter/material.dart';

Color dan = Color.fromARGB(255, 125, 146, 184);

class storePage extends StatefulWidget {
  @override
  State<storePage> createState() => store();
}

class store extends State<storePage> with SingleTickerProviderStateMixin {
  TabController? _tabController;
  double appBarHeight = 90.0; // 设置AppBar的高度
  List<String> qhc = [
    '青花一把莲纹盘',
    '青花九龙海水纹梅瓶',
    '青花福山寿海纹石榴尊',
    '青花莲纹观赏盘',
    '青花花卉纹大盘',
    '青花风景观赏盘',
    '青花凤穿牡丹盘',
    '青花山间飞鸟观赏盘',
    '景德镇梵尼威瓷花瓶',
    '青花手绘鱼戏塘盘',
    '青花凤纹瓷盘',
    '青花莲纹瓷盘',
    '青花鱼纹戏水盘',
    '青花矾红竹菊赏盘',
    '青花竹林七贤梅瓶',
    '青花山水楼阁船纹八方盘',
    '青花瓷摆件套装',
  ];
  List<String> qhcmn = [
    '￥699',
    '￥999',
    '￥699',
    '￥399',
    '￥499',
    '￥299',
    '￥599',
    '￥299',
    '￥799',
    '￥599',
    '￥399',
    '￥699',
    '￥299',
    '￥299',
    '￥899',
    '￥999',
    '￥699',
  ];
  List<String> fs = [
    '蓝染裹身裙',
    '青花薄纱长裙',
    '青花蓝汉服',
    '青花凤纹蓝白男装',
    '欧式青花瓷礼服',
    '青花薄纱长袍',
    '简约青花女装长裙',
    '青花水纹礼服',
    '青花水墨长裙',
    '青花唐装',
    '镜花水月礼服',
    '青花拖地长裙',
    '青花拖尾裙',
    '景泰蓝袍',
    '裹身素面裙',
    '圆尾青花长裙',
    '水墨连衣长裙',
    '青花素面袍',
    '圆领青花裹身裙',
    '青花凤尾裙',
    '中式高领礼服',
    '国风青花瓷礼服',
    '镶边素面长裙',
    '水墨立领唐装',
    '中式摆地青花裙',
    '圆领青花唐服',
    '中式圆领拖尾裙',
  ];
  List<String> fsmn = [
    '￥699',
    '￥499',
    '￥598',
    '￥599',
    '￥688',
    '￥579',
    '￥469',
    '￥799',
    '￥699',
    '￥569',
    '￥469',
    '￥599',
    '￥598',
    '￥439',
    '￥499',
    '￥599',
    '￥579',
    '￥589',
    '￥599',
    '￥679',
    '￥759',
    '￥698',
    '￥549',
    '￥679',
    '￥689',
    '￥599',
    '￥659',
  ];
  List<String> wc = [
    '青花瓷精品画',
    '立体山水画瓷杯',
    '水纹瓷杯',
    '山水立体青花瓷摆件',
    '青花瓷纹饰手提包',
    '水波林木波纹瓷杯',
    '3D云纹高塔瓷杯',
    '荷花瓷画',
    '花边青花手提包',
    '立体山水草木瓷杯',
    '国风立体山河咖啡杯',
    '青花瓷纹饰手提包',
    '梅花纹饰手提包',
    '青花山水茶杯',
    '青花纹饰油纸伞',
    '艺术青花瓷摆件',
    '山水一体青花瓷茶杯',
    '白蓝青花瓷摆件',
    '海洋生物青花瓷画',
    '立体浪纹搪瓷杯',
    '青花瓷庭院摆件',
  ];
  List<String> wcmn = [
    '￥79',
    '￥59',
    '￥59',
    '￥99',
    '￥188',
    '￥79',
    '￥168',
    '￥59',
    '￥49',
    '￥39',
    '￥178',
    '￥69',
    '￥49',
    '￥198',
    '￥209',
    '￥79',
    '￥59',
    '￥69',
    '￥59',
    '￥69',
    '￥49',
  ];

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
          title: TextField(
            decoration: InputDecoration(
              hintText: '搜索',
              border: InputBorder.none,
              prefixIcon: Icon(Icons.search),
            ),
          ),
          bottom: TabBar(
            controller: _tabController,
            tabs: [
              //青花瓷
              Tab(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      '青花瓷',
                      style: TextStyle(fontSize: 16.0),
                    ),
                  ),
                ),
              ),
              //服饰
              Tab(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      '服饰',
                      style: TextStyle(fontSize: 16.0),
                    ),
                  ),
                ),
              ),
              //文创
              Tab(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      '文创',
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
          //青花瓷
          Padding(
            padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
            child: CustomScrollView(
              slivers: [
                SliverGrid(
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 200,
                    mainAxisSpacing: 10.0,
                    crossAxisSpacing: 10.0,
                    childAspectRatio: 0.7,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (BuildContext context, int index) {
                      String imagePath =
                          'assets/zcn/image/qinghuaci/qhc${index % 17 + 1}.png'; // 根据索引加载不同的图片
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => goodsPage1(),
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 212, 219, 232),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Align(
                                alignment: Alignment.topCenter,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10.0),
                                    topRight: Radius.circular(10.0),
                                  ),
                                  child: Image.asset(
                                    imagePath,
                                    width: 200,
                                    height: 170,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              //价格
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding: EdgeInsets.only(left: 5),
                                  child: Text(
                                    qhcmn[index % qhcmn.length],
                                    style: TextStyle(
                                      color: dan,
                                      fontSize: 16.0,
                                    ),
                                  ),
                                ),
                              ),
                              //名字
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding: EdgeInsets.only(left: 5),
                                  child: Text(
                                    qhc[index % qhc.length],
                                    style: TextStyle(
                                      color: dan,
                                      fontSize: 16.0,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    childCount: 50,
                  ),
                ),
              ],
            ),
          ),
          //服饰
          Padding(
            padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
            child: CustomScrollView(
              slivers: [
                SliverGrid(
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 200,
                    mainAxisSpacing: 10.0,
                    crossAxisSpacing: 10.0,
                    childAspectRatio: 0.7,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (BuildContext context, int index) {
                      String imagePath =
                          'assets/zcn/image/fushi/fs${index % 27 + 1}.png'; // 根据索引加载不同的图片
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => goodsPage2(),
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 212, 219, 232),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Align(
                                alignment: Alignment.topCenter,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10.0),
                                    topRight: Radius.circular(10.0),
                                  ),
                                  child: Image.asset(
                                    imagePath,
                                    width: 200,
                                    height: 170,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              //价格
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding: EdgeInsets.only(left: 5),
                                  child: Text(
                                    fsmn[index % fsmn.length],
                                    style: TextStyle(
                                      color: dan,
                                      fontSize: 16.0,
                                    ),
                                  ),
                                ),
                              ),
                              //名字
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding: EdgeInsets.only(left: 5),
                                  child: Text(
                                    fs[index % fs.length],
                                    style: TextStyle(
                                      color: dan,
                                      fontSize: 16.0,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    childCount: 50,
                  ),
                ),
              ],
            ),
          ),
          //文创
          Padding(
            padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
            child: CustomScrollView(
              slivers: [
                SliverGrid(
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 200,
                    mainAxisSpacing: 10.0,
                    crossAxisSpacing: 10.0,
                    childAspectRatio: 0.7,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (BuildContext context, int index) {
                      String imagePath =
                          'assets/zcn/image/wenchuang/wc${index % 21 + 1}.png'; // 根据索引加载不同的图片
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => goodsPage3(),
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 212, 219, 232),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Align(
                                alignment: Alignment.topCenter,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10.0),
                                    topRight: Radius.circular(10.0),
                                  ),
                                  child: Image.asset(
                                    imagePath,
                                    width: 200,
                                    height: 170,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              //价格
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding: EdgeInsets.only(left: 5),
                                  child: Text(
                                    wcmn[index % wcmn.length],
                                    style: TextStyle(
                                      color: dan,
                                      fontSize: 16.0,
                                    ),
                                  ),
                                ),
                              ),
                              //名字
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding: EdgeInsets.only(left: 5),
                                  child: Text(
                                    wc[index % wc.length],
                                    style: TextStyle(
                                      color: dan,
                                      fontSize: 16.0,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    childCount: 50,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
