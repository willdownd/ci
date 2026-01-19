import 'package:flutter/material.dart';

Color dan = Color.fromARGB(255, 125, 146, 184);

class goodsPage3 extends StatefulWidget {
  @override
  State<goodsPage3> createState() => goods3();
}

class goods3 extends State<goodsPage3> {
  final List<String> imageList = [
    'assets/zcn/image/wenchuang/wc1.png',
    'assets/zcn/image/wenchuang/wc3.png',
    'assets/zcn/image/wenchuang/wc7.png',
    'assets/zcn/image/wenchuang/wc9.png',
    'assets/zcn/image/wenchuang/wc11.png',
    'assets/zcn/image/wenchuang/wc15.png',
    'assets/zcn/image/wenchuang/wc18.png',
    'assets/zcn/image/wenchuang/wc14.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        backgroundColor: dan.withOpacity(0.3),
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: double.infinity,
        color: dan.withOpacity(0.3),
        child: ListView(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: 400,
              child: PageView.builder(
                itemCount: imageList.length,
                itemBuilder: (context, index) {
                  return ClipRRect(
                    child: Image.asset(
                      imageList[index],
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),
            //上方container
            Padding(
              padding: EdgeInsets.fromLTRB(10, 10, 10, 0),
              child: Container(
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                ),
                child: Flexible(
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          child: Text(
                            '￥79',
                            style: TextStyle(fontSize: 50, color: dan),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
                        child: Container(
                          child: Text(
                            '青花瓷文创产品 青花瓷茶杯 创意绘画 青花纹饰雨伞 创意青花摆件',
                            style: TextStyle(fontSize: 20),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Row(
                        children: [
                          SizedBox(
                            width: 25,
                          ),
                          Container(
                            child: Row(
                              children: [
                                Container(
                                  child: Image.asset(
                                    'assets/zcn/image/fx.png',
                                    height: 20,
                                  ),
                                ),
                                SizedBox(
                                  width: 3,
                                ),
                                Container(
                                  child: Text('分享'),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 70,
                          ),
                          Container(
                            child: Row(
                              children: [
                                Container(
                                  child: Image.asset(
                                    'assets/zcn/image/sc.png',
                                    height: 20,
                                  ),
                                ),
                                SizedBox(
                                  width: 3,
                                ),
                                Container(
                                  child: Text('收藏'),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 70,
                          ),
                          Container(
                            child: Row(
                              children: [
                                Container(
                                  child: Image.asset(
                                    'assets/zcn/image/gd.png',
                                    height: 20,
                                  ),
                                ),
                                SizedBox(
                                  width: 3,
                                ),
                                Container(
                                  child: Text('更多'),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 20,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            //中间container
            Padding(
              padding: EdgeInsets.fromLTRB(10, 10, 10, 0),
              child: Container(
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                ),
                child: Flexible(
                  child: Column(
                    children: [
                      //选择
                      Padding(
                        padding: EdgeInsets.fromLTRB(0, 5, 0, 5),
                        child: Container(
                          child: Row(
                            children: [
                              SizedBox(
                                width: 10,
                              ),
                              Container(
                                child: Text(
                                  '选择',
                                  style: TextStyle(
                                      fontSize: 20, color: Colors.grey),
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Container(
                                child: Flexible(
                                  child: Text(
                                    '已选：创意青花瓷画作，50×50+画框，1件，可选服务',
                                    style: TextStyle(fontSize: 20),
                                  ),
                                ),
                              ),
                              Container(
                                child: Icon(
                                  Icons.navigate_next,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      //配送
                      Padding(
                        padding: EdgeInsets.fromLTRB(0, 5, 0, 5),
                        child: Container(
                          child: Row(
                            children: [
                              SizedBox(
                                width: 10,
                              ),
                              Container(
                                child: Text(
                                  '配送',
                                  style: TextStyle(
                                      fontSize: 20, color: Colors.grey),
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Container(
                                child: Flexible(
                                  child: Text(
                                    '现货，现在下单，承诺1日后发货',
                                    style: TextStyle(fontSize: 20),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Container(
                                child: Icon(
                                  Icons.navigate_next,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      //运费
                      Padding(
                        padding: EdgeInsets.fromLTRB(0, 5, 0, 5),
                        child: Container(
                          child: Row(
                            children: [
                              SizedBox(
                                width: 10,
                              ),
                              Container(
                                child: Text(
                                  '运费',
                                  style: TextStyle(
                                      fontSize: 20, color: Colors.grey),
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Container(
                                child: Flexible(
                                  child: Text(
                                    '在线支付免运费（请以提交订单时为准）',
                                    style: TextStyle(fontSize: 20),
                                  ),
                                ),
                              ),
                              Container(
                                child: Icon(
                                  Icons.navigate_next,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            //下方container
            Padding(
              padding: EdgeInsets.fromLTRB(10, 10, 10, 0),
              child: Container(
                height: 3080,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: dan.withOpacity(0),
                ),
                child: ListView(
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 380,
                        child: Image.asset(
                          'assets/zcn/image/wenchuang/wc1.png',
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 390,
                        child: Image.asset(
                          'assets/zcn/image/wenchuang/wc3.png',
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 380,
                        child: Image.asset(
                          'assets/zcn/image/wenchuang/wc7.png',
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 330,
                        child: Image.asset(
                          'assets/zcn/image/wenchuang/wc9.png',
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 380,
                        child: Image.asset(
                          'assets/zcn/image/wenchuang/wc11.png',
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 390,
                        child: Image.asset(
                          'assets/zcn/image/wenchuang/wc15.png',
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 380,
                        child: Image.asset(
                          'assets/zcn/image/wenchuang/wc18.png',
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 370,
                        child: Image.asset(
                          'assets/zcn/image/wenchuang/wc14.png',
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        height: 66,
        child: Row(
          children: [
            Container(
              width: 50,
              child: Column(
                children: [
                  Container(
                    height: 30,
                    child: Image.asset(
                      'assets/zcn/image/dp.png',
                      height: 30,
                      width: 30,
                    ),
                  ),
                  SizedBox(
                    width: 3,
                  ),
                  Container(
                    child: Text(
                      '店铺',
                      style: TextStyle(fontSize: 10),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 50,
              child: Column(
                children: [
                  Container(
                    height: 30,
                    child: Image.asset(
                      'assets/zcn/image/kf.png',
                      height: 30,
                      width: 30,
                    ),
                  ),
                  Container(
                    child: Text(
                      '客服',
                      style: TextStyle(fontSize: 10),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 50,
              child: Column(
                children: [
                  Container(
                    height: 30,
                    child: Image.asset(
                      'assets/zcn/image/gwc.png',
                      height: 30,
                      width: 30,
                    ),
                  ),
                  Container(
                    child: Text(
                      '购物车',
                      style: TextStyle(fontSize: 10),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 10,
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: dan.withOpacity(0.3),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    bottomLeft: Radius.circular(25),
                  ),
                ),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    '加入购物车',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: dan,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(25),
                    bottomRight: Radius.circular(25),
                  ),
                ),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    '立即购买',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
