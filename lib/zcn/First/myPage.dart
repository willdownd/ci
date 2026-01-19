import 'package:ci/zcn/Second/aboutPage.dart';
import 'package:ci/zcn/Second/centerPage.dart';
import 'package:ci/zcn/Second/collectPage.dart';
import 'package:ci/zcn/Second/creationPage.dart';
import 'package:ci/zcn/Second/friendsPage.dart';
import 'package:ci/zcn/Second/historyPage.dart';
import 'package:ci/zcn/Second/kfPage.dart';
import 'package:ci/zcn/Second/likePage.dart';
import 'package:ci/zcn/Second/orderPage.dart';
import 'package:ci/zcn/Second/setPage.dart';
import 'package:ci/zcn/Second/sharePage.dart';
import 'package:ci/zcn/Second/switchPage.dart';
import 'package:ci/zcn/Second/creationCenterPage.dart';
import 'package:ci/zcn/Second/usPage.dart';
import 'package:ci/zcn/Second/walletPage.dart';
import 'package:flutter/material.dart';

Color dan = Color.fromARGB(255, 125, 146, 184);

class myPage extends StatefulWidget {
  @override
  State<myPage> createState() => my();
}

class my extends State<myPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [dan, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            topInfo(context),
            commonFunction(),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: dan,
        title: Text('我的'),
        centerTitle: true,
      ),
    );
  }

  Padding topInfo(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(35, 0, 10, 20),
      child: Row(
        children: [
          GestureDetector(
            child: ClipOval(
              child: Image.network(
                'https://img2.baidu.com/it/u=1622608871,4090548653&fm=253&fmt=auto&app=138&f=JPEG?w=500&h=500',
                width: 70,
                height: 70,
                fit: BoxFit.cover,
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return centerPage();
                  },
                ),
              );
            },
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 80, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'chenan-Z',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
                ),
                Text(
                  'ID:chinaci001',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
          TextButton(
            style: ButtonStyle(
              minimumSize: MaterialStateProperty.all(Size(30, 30)),
              shape: MaterialStateProperty.all(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            child: Icon(
              Icons.create,
              size: 28,
              color: Colors.black,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return centerPage();
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Container commonFunction() {
    return Container(
      margin: EdgeInsets.all(5),
      width: 330,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 330,
            height: 80,
            decoration: BoxDecoration(
              color: Color.fromARGB(200, 248, 248, 255),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    //订单
                    Column(
                      children: [
                        IconButton(
                          icon: Icon(IconData(0xe61c, fontFamily: 'order'),
                              size: 40),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return orderPage();
                                },
                              ),
                            );
                          },
                          color: dan,
                        ),
                        Text('订单'),
                      ],
                    ),
                    //钱包
                    Column(
                      children: [
                        IconButton(
                          icon: Icon(Icons.wallet, size: 40),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return walletPage();
                                },
                              ),
                            );
                          },
                          color: dan,
                        ),
                        Text('钱包'),
                      ],
                    ),
                    //喜欢
                    Column(
                      children: [
                        IconButton(
                          icon: Icon(Icons.favorite, size: 40),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return likePage();
                                },
                              ),
                            );
                          },
                          color: dan,
                        ),
                        Text('喜欢'),
                      ],
                    ),
                    //收藏
                    Column(
                      children: [
                        IconButton(
                          icon: Icon(IconData(0xe61a, fontFamily: 'collect'),
                              size: 40),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return collectPage();
                                },
                              ),
                            );
                          },
                          color: dan,
                        ),
                        Text('收藏'),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            width: 330,
            height: 80,
            decoration: BoxDecoration(
              color: Color.fromARGB(200, 248, 248, 255),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    //创意
                    Column(
                      children: [
                        IconButton(
                          icon: Icon(IconData(0xe60f, fontFamily: 'idea'),
                              size: 40),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return creationPage();
                                },
                              ),
                            );
                          },
                          color: dan,
                        ),
                        Text('创意'),
                      ],
                    ),
                    //关注
                    Column(
                      children: [
                        IconButton(
                          icon: Icon(Icons.people_alt_outlined, size: 40),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return friendsPage();
                                },
                              ),
                            );
                          },
                          color: dan,
                        ),
                        Text('关注'),
                      ],
                    ),
                    //历史
                    Column(
                      children: [
                        IconButton(
                          icon: Icon(Icons.access_time, size: 40),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return historyPage();
                                },
                              ),
                            );
                          },
                          color: dan,
                        ),
                        Text('历史'),
                      ],
                    ),
                    //分享
                    Column(
                      children: [
                        IconButton(
                          icon: Icon(IconData(0xe630, fontFamily: 'fly'),
                              size: 40),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return sharePage();
                                },
                              ),
                            );
                          },
                          color: dan,
                        ),
                        Text('分享'),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            width: 330,
            height: 340,
            decoration: BoxDecoration(
              color: Color.fromARGB(200, 248, 248, 255),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListView(
              physics: NeverScrollableScrollPhysics(),
              children: [
                //创作中心
                ListTile(
                  leading: Icon(
                    IconData(0xe633, fontFamily: 'createCenter'),
                    color: dan,
                  ),
                  title: Text('创作中心'),
                  trailing: Icon(Icons.navigate_next),
                  contentPadding: EdgeInsets.symmetric(horizontal: 20.0),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return creationCenterPage();
                        },
                      ),
                    );
                  },
                ),
                //设置
                ListTile(
                  leading: Icon(
                    IconData(0xe659, fontFamily: 'setting'),
                    color: dan,
                  ),
                  title: Text('设置'),
                  trailing: Icon(Icons.navigate_next),
                  contentPadding: EdgeInsets.symmetric(horizontal: 20.0),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return setPage();
                        },
                      ),
                    );
                  },
                ),
                //客服
                ListTile(
                  leading: Icon(
                    IconData(0xe524, fontFamily: 'kf'),
                    color: dan,
                  ),
                  title: Text('客服'),
                  trailing: Icon(Icons.navigate_next),
                  contentPadding: EdgeInsets.symmetric(horizontal: 20.0),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return kfPage();
                        },
                      ),
                    );
                  },
                ),
                //关于瓷艺
                ListTile(
                  leading: Icon(
                    IconData(0xe72d, fontFamily: 'about'),
                    color: dan,
                  ),
                  title: Text('关于瓷艺'),
                  trailing: Icon(Icons.navigate_next),
                  contentPadding: EdgeInsets.symmetric(horizontal: 20.0),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return aboutPage();
                        },
                      ),
                    );
                  },
                ),
                //联系我们
                ListTile(
                  leading: Icon(
                    IconData(0xe68a, fontFamily: 'us'),
                    color: dan,
                  ),
                  title: Text('联系我们'),
                  trailing: Icon(Icons.navigate_next),
                  contentPadding: EdgeInsets.symmetric(horizontal: 20.0),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return usPage();
                        },
                      ),
                    );
                  },
                ),
                //切换账号
                ListTile(
                  leading: Icon(
                    IconData(0xe60c, fontFamily: 'switch'),
                    color: dan,
                  ),
                  title: Text('切换账号'),
                  trailing: Icon(Icons.navigate_next),
                  contentPadding: EdgeInsets.symmetric(horizontal: 20.0),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return switchPage();
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
