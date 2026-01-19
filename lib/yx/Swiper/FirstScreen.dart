import 'package:ci/yx/home_page.dart';
import 'package:flutter/material.dart';

class FirstScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    Color dan = Color.fromARGB(255, 125, 146, 184);

    return Stack(
      children: [
        Positioned(
            top: screenHeight / 9,
            left: 40,
            right: 40,
            child: Center(
              child: Container(
                width: 300,
                height: 300,
                child:  Image.asset(
                  'assets/1.jpg',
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
                                  // 处理返回按钮的逻辑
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
                                        '红坎岭陶艺园—练泥方法大解密',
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
                                    Container(
                                        child: Column(
                                          children: [
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: Container(
                                                child: Text("详情"),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 5,
                                            ),
                                            Container(
                                              child: Text(
                                                ' 练泥是制作陶艺工序的第一道工序，就是把白不入水池内浸泡。然后用木楸不断搅拌，漂去浮渣，筛以马尾细箩，沉淀后用细绢袋装浆渗水，放无底木匣内，上用石压，去水成泥，然后用锹反复反转，使之纯精结实。练泥的目的是为了去除黏土中的空气和杂质，使黏土致密，湿度均匀，以利于成形。练泥的方法主要有两种：第一种方法是手工练泥。第二种方法是机械练泥，手工练泥的方法是沿袭古人的传统方法。传统手工的练泥方法很多，有菊花形练泥法、摔掷练泥法等。普遍使用的练泥方法是菊花形练泥法，这种方法可以使和土经过有规则的挤压揉练，将黏土中的气泡和杂质挤压到外表，以便去除。如果坯体中存在气泡，那么在烧制的过程中，就会因空气受热膨胀，导致陶器爆裂。机械练泥的机器有两种：一是普通型的，二是真空型的。真空练泥机能练出湿度均匀便于使用的黏土。陶艺品经过数十年工业化生产后，人们已经逐渐认识到原始的手工泥料比机制泥料更能体现紫砂的本质和特性。',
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



                                  ]),
                            ),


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
