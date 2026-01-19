import 'package:flutter/material.dart';
import 'detailpage.dart';

/*推荐页*/
class RecommendPage extends StatefulWidget {
  const RecommendPage({super.key});

  @override
  State<RecommendPage> createState() => _RecommendPage();
}

class _RecommendPage extends State<RecommendPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Scrollbar(
        child: ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: listData.length,
          //条目个数：获取数据的个数
          separatorBuilder: (context, index) {
            // <-- SEE HERE
            return const Divider();
          },
          //分割线必要参数
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                if (index == 0) {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => First()));
                } else if (index == 1) {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => Second()));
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

                // 处理点击事件，可以在此处实现跳转逻辑
                print('Image $index clicked');
                // 在这里添加跳转代码
                // 例如，可以使用Navigator.push进行页面跳转
              },
              child: ListTile(
                title: Text(listData[index]["title"]),
                //大标题
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start, //左对齐
                  children: [
                    const SizedBox(height: 10), //设置title和subtitle的间距
                    Text(listData[index]["subtitle"],
                        style:
                            const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                //小标题
                trailing: Image.network(listData[index]["image"],
                    fit: BoxFit.fill, width: 120, height: 80),
                //右侧图片
                visualDensity: const VisualDensity(vertical: 4),
                //增加item高度,优化布局，便于图片展示
                minVerticalPadding: 0, //组件内边距，title和分割线的垂直间距
              ),
            );
          },
        ),
      ),
    );
  }

  //数据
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
}
