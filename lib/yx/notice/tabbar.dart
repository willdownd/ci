import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:ci/yx/person.dart';
import 'package:ci/yx/shop.dart';
import 'package:ci/yx/create.dart';
import '../home_page.dart';

class ScaffoldRoute extends StatefulWidget {
  const ScaffoldRoute({super.key});

  @override
  _ScaffoldRouteState createState() => _ScaffoldRouteState();
}

class _ScaffoldRouteState extends State<ScaffoldRoute>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  int currentIndex = 0;

  final List tabBodies = [
    const HomePage(),
    const CategoryPage(),
    const CartPage(),
    const MemberPage(),
  ];

  var currentPage;

  @override
  void initState() {
    super.initState();
    currentPage = tabBodies[currentIndex];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //backgroundColor: const Color.fromARGB(255, 121, 181, 170),
      //导航栏
      //title: const Text(""),
      //actions: const <Widget>[
      //导航栏右侧菜单
      // IconButton(
      //  icon: const Icon(IconData(0xe62f, fontFamily: "myIcons")),
      // onPressed: () {
      //  Navigator.push(context, MaterialPageRoute(builder: (context) {
      //   return const ScanRoute();
      //}));
      // }),
      //],
      // ),
      //drawer: const MyDrawer(), //抽屉
      bottomNavigationBar: CurvedNavigationBar(
        color: const Color.fromARGB(255, 79, 121, 189),
        backgroundColor: const Color.fromARGB(255, 232, 243, 239),
        index: currentIndex,
        items: const <Widget>[
          Icon(
            Icons.home,
            size: 30,
          ),
          Icon(Icons.shopping_cart, size: 30),
          Icon(Icons.create, size: 30),
          Icon(Icons.person, size: 30),
        ],
        onTap: (index) {
          //Handle button tap
          setState(() {
            currentIndex = index;
            currentPage = tabBodies[currentIndex];
          });
        },
      ),
      body: currentPage,
    );
  }

  headline6(Text text) {}
}
