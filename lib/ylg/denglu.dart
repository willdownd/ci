import 'package:ci/ylg/zhuce.dart';
import 'package:ci/zcn/whole/main.dart';
import 'package:flutter/material.dart';

import '../yx/home_page.dart';

//登录界面
class LoginPage extends StatefulWidget {
  static String tag = 'login-page';

  // 用于验证用户凭据的方法
  bool isValidCredentials() {
    // 在此处执行用户凭据的验证逻辑 // 如果凭据有效，返回 true；否则返回 false
    return true; // 临时示例，您需要替换为实际的验证逻辑
  }

  void handleLogin(BuildContext context) {
    // 验证用户输入
    if (isValidCredentials()) {
      // 如果凭据有效，导航到主页
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => HomePage(),
        ),
      );
    } else {
      //
      // 显示登录错误消息（示例中未包含，您可以自行添加）
    }
  }

  @override
  _LoginPageState createState() => new _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    final logo = Hero(
      //飞行动画
      tag: 'hero',
      child: CircleAvatar(
        //圆形图片组件
        backgroundColor: Colors.transparent, //透明
        radius: 48.0, //半径
        child: Image.asset("assets/iconfonts/logo.png"), //图片
      ),
    );
    final email = TextFormField(
      //用户名
      keyboardType: TextInputType.emailAddress,
      autofocus: false, //是否自动对焦
      decoration: InputDecoration(
        hintText: '请输入用户名',
        //提示内容
        contentPadding: EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
        //上下左右边距设置
        border: OutlineInputBorder(),
      ),
    );
    final password = TextFormField(
      //密码
      autofocus: false,
      obscureText: true,
      decoration: InputDecoration(
        hintText: '请输入密码',
        contentPadding: EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
        border: OutlineInputBorder(),
      ),
    );
    final loginButton = Padding(
      padding: EdgeInsets.symmetric(vertical: 16.0), //上下各添加16像素补白
      child: Material(
        borderRadius: BorderRadius.circular(30.0), // 圆角度
        shadowColor: Colors.lightBlueAccent.shade100, //阴影颜色
        elevation: 5.0, //浮动的距离
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: MaterialButton(
            minWidth: 200.0,
            height: 42.0,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return Major();
                  },
                ),
              );
            },
            color: Color.fromARGB(255, 111, 142, 199),
            //按钮颜色
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
            child: Text(
              '登 录',
              style: TextStyle(color: Colors.white, fontSize: 20.0),
            ),
          ),
        ),
      ),
    );
    final forgotLabel = TextButton(
      child: Text(
        '无账号？去注册',
        style: TextStyle(color: Colors.black54, fontSize: 18.0),
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return zhuce();
            },
          ),
        );
      },
    );
    return Scaffold(
      //背景
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              child: Image.asset(
                "assets/images/背景.jpg",
                fit: BoxFit.fitHeight,
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: ListView(
                    //将这些组件全部放置在ListView中
                    shrinkWrap: true,
                    //内容适配
                    padding: EdgeInsets.only(left: 24.0, right: 24.0),
                    //左右填充24个像素块
                    children: [
                      logo,
                      SizedBox(
                        height: 48.0,
                      ),
                      email,
                      SizedBox(
                        height: 8.0,
                      ),
                      password,
                      SizedBox(
                        height: 24.0,
                      ),
                      loginButton,
                      forgotLabel,
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
