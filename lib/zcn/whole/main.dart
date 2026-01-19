import 'package:ci/zcn/First/homePage.dart';
import 'package:ci/zcn/First/myPage.dart';
import 'package:ci/zcn/First/createPage.dart';
import 'package:ci/zcn/First/storePage.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/services.dart';
import '../../ylg/denglu.dart';

void main() => runApp(MyApp());

Color dan = Color.fromARGB(255, 125, 146, 184);

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: SplashScreen(),
    );
  }
}

class Major extends StatefulWidget {
  @override
  State<Major> createState() => _MajorState();
}

class _MajorState extends State<Major> with SingleTickerProviderStateMixin {
  late TabController tabController;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    tabController = TabController(
      vsync: this,
      length: 4,
    )..addListener(
        () {
          setState(
            () {
              currentIndex = tabController.index;
            },
          );
        },
      );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      child: Scaffold(
        body: pages[currentIndex],
        bottomNavigationBar: CurvedNavigationBar(
          height: 61,
          color: dan,
          backgroundColor: Colors.white,
          items: [
            Icon(IconData(0xe8c6, fontFamily: 'home'), size: 30),
            Icon(IconData(0xe613, fontFamily: 'create'), size: 30),
            Icon(IconData(0xe79f, fontFamily: 'store'), size: 30),
            Icon(IconData(0xe620, fontFamily: 'me'), size: 30),
          ],
          onTap: (index) {
            setState(
              () {
                currentIndex = index;
              },
            );
          },
        ),
      ),
      onWillPop: () async {
        SystemNavigator.pop();
        return false;
      },
    );
  }
}
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: Image.asset('assets/zcn/image/shan.png'),
        )
      ),
    );
  }
}


final pages = [homePage(), createPage(), storePage(), myPage()];
