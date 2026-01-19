import 'package:flutter/material.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../cupertino_share.dart';

/*新闻详情页*/
class First extends StatefulWidget {
  const First({super.key});

  @override
  State<First> createState() => _FirstPage();
}

class _FirstPage extends State<First> {
  void _showCustomBottomSheet(BuildContext context) {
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
                child: TextButton(
                  onPressed: () {},
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.only(top: 33.0, bottom: 33.0),
                    child: Text(
                      "bottomSheet的内容",
                    ),
                  ),
                ),
              ),
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          foregroundColor: Colors.black, //字体颜色
          backgroundColor: const Color(0xFFFBFBFB), //顶部背景色
          title: const Text('最新新闻',
              style: TextStyle(fontWeight: FontWeight.w300, fontSize: 15)),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.more_horiz), //更多操作
            ),
          ],
        ),
        body: Scrollbar(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      tile(), //标题+作者+关注
                      picture(), //图片
                      articleContent(), // 文章内容
                      statement(), // 版权声明
                    ],
                  ),
                ),
              ), //实现底部固定必需
              bottomFix() //底部固定栏（点赞+收藏+分享）
            ],
          ),
        ) //进度条
        );
  }

  /*标题+作者*/
  Container tile() {
    return Container(
      margin: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(list["title"]!,
              style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                  color: Colors.black)),
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, //主轴(水平方向)两端对齐
              children: [
                Text(list["subtitle"]!,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Colors.grey)),
                TextButton(
                  style: ButtonStyle(
                    minimumSize:
                        MaterialStateProperty.all(const Size(64, 24)), //按钮宽高设置
                    backgroundColor:
                        MaterialStateProperty.all(Colors.blueAccent), //背景颜色
                    foregroundColor:
                        MaterialStateProperty.all<Color>(Colors.white), //字体颜色
                    shape: MaterialStateProperty.all(RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8))), //圆角
                  ), //扁平风格按钮
                  child: const Text('关注'),
                  onPressed: () {},
                ),
              ])
        ],
      ),
    );
  }

  /*图片*/
  Padding picture() {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: Image.network(list["image"]!,
          fit: BoxFit.fill, width: 500, height: 240), // 图片,
    );
  }

  /*文章内容*/
  Padding articleContent() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Text(list["content"]!,
          style: const TextStyle(
              fontWeight: FontWeight.w300, fontSize: 16, color: Colors.black)),
    );
  }

  //数据
  var list = {
    "title": "解码千余年青花瓷文化史，“青花的故事”特展保利艺术博物馆重磅呈现",
    "subtitle": "星视距",
    "image": "https://imagepphcloud.thepaper.cn/pph/image/201/881/851.jpg",
    "content":
        "2022年6月20日14:00，“青花的故事”——景德镇御窑遗址所出与海内外珍藏元明青花瓷器对比展VIP导览直播举行，北京保利拍卖中国古董珍玩艺术总监李移舟、景德镇御窑博物馆顾问王澜与北京保利拍卖中国古董珍玩瓷器造像工艺品部总经理李嘉伟为大家导览本次特展的重磅展品。在展览现场，王澜表示这次展览精选了90余件复原和标本，由保利艺术博物馆精选了近90件传世元明青花精品，梳理出青花瓷的源与流。 本次特展由景德镇御窑博物院、保利艺术博物馆和保利艺术研究院联合举办，以探寻中国青花瓷器的源流发展为脉络，涵盖景德镇御窑博物院收藏元、明两代御窑青花标本九十件与海内外珍藏元、明青花器九十余件进行对比展览。深度挖掘自青花发源以来，元、明两代以青花为主线的陶瓷烧造历史与人文背景，还原中国陶瓷史最为辉煌灿烂的一段佳话。从东方到全球,世界文化符号 “青花瓷” 青花瓷，英文名blue and white，以“青”为灵魂，用含氧化钴的钴矿为原料，在陶瓷坯体上描绘纹饰，再罩上一层透明釉，经约1250 - 1350◦C高温一次烧成，是源于中国，遍行世界的一种白地蓝花的高温釉下彩瓷器。具有着色力强，发色鲜艳，烧成率高，呈色稳定等特点，是中国瓷器名扬天下的主流品种。青花瓷器滥觞于9世纪唐代巩县窑，成熟于14世纪早期元代景德镇窑，辉煌于15世纪初的大明永乐、宣德两朝景德镇珠山“御器厂”，是中华文明与伊斯兰文明在科技、贸易、人文与艺术交流中共同催生的一枝奇葩。随着郑和七下西洋的航程，青花瓷的传播也遍及东南亚、波斯湾、印度、近东、北非与东非海岸。自成化御窑以降，青花用料的国产化与胎釉质地进一步提升使得“青花”愈加富于中国本土艺韵。自正德年间（1506-1521）起 ，景德镇开始接受葡萄牙王室青花纹章瓷订单。在欧洲人主导的“大航海时代”，青花瓷器为欧洲王室贵族的狂热追求，嘉靖、万历间大量外销欧洲，进行了双向的文化交流。明末清初的17世纪晚期，每年行销欧洲的中国瓷器以数百万件计，尤其“青花瓷”成为欧洲上流社会宫殿居室的标志性陈设，是财富与品味的象征。至18世纪，欧、亚、非、美各大洲均有青花瓷器的收藏与传承。纵观青花瓷的发展史，不同的时期所用的青料都有所差异，这也让每一时代都诞生了具有独特时代特征的青花瓷器。本次展览的亮点之一，是以诸多实物形式再现中国青花瓷千余年演变过程。最早可追溯的青花瓷器，可见1975年扬州唐代地层出土的蓝彩瓷片及黑石号出水之河南巩县窑白釉蓝彩器，为波斯进口钴蓝料绘制。这一时期的青花极大的受到伊斯兰文化的影响，“黑石号”青花盘与在扬州出土的唐青花碎片上的纹饰，以散叶夹菱形纹为代表，类似于波斯伊斯兰纹饰，充满异域风格。本次展览中的唐青花花叶纹执壶标本亦为同类风格作品。"
  };

  /*版权声明*/
  Padding statement() {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Text('版权声明',
          style: TextStyle(
              fontWeight: FontWeight.w600, fontSize: 14, color: Colors.grey)),
    );
  }


  Color buttonColor = Colors.grey; // 初始按钮颜色为蓝色

  void changeButtonColor() {
    setState(() {
      // 在点击按钮时切换按钮颜色为红色
      buttonColor = Colors.red;
    });
  }

  /*底部固定栏（点赞+收藏+分享）*/
  SizedBox bottomFix() {
    return SizedBox(
      width: 500,
      height: 50,
      child: ButtonBar(children: [
        IconButton(
          color: buttonColor,
          icon: const Icon(CupertinoIcons.heart),
          onPressed: changeButtonColor,

        ),
        IconButton(
          color: Colors.grey,
          icon: const Icon(Icons.star_border_outlined),
          onPressed: () {
            // Navigator.push(
            //     context,
            //     MaterialPageRoute(
            //         builder: (context) =>  CupertinoSharePage()));
          },
        ),
        IconButton(
          color: Colors.grey,
          icon: const Icon(Icons.share),
          onPressed: () {
            _showCustomBottomSheet(context);
          },
        ),
      ]),
    );
  }
}

class CustomBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      child: Column(
        children: <Widget>[
          ListTile(
            leading: Icon(Icons.share),
            title: Text("分享"),
            onTap: () {
              // 处理分享操作
              Navigator.pop(context); // 关闭底部弹窗
            },
          ),
          ListTile(
            leading: Icon(Icons.delete),
            title: Text("删除"),
            onTap: () {
              // 处理删除操作
              Navigator.pop(context); // 关闭底部弹窗
            },
          ),
          // 可以添加更多的列表项或其他小部件
        ],
      ),
    );
  }
}

class Second extends StatefulWidget {
  const Second({super.key});


  @override
  State<Second> createState() => _SecondPage();
}

class _SecondPage extends State<Second> {
  void _showCustomBottomSheet(BuildContext context) {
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
                child: TextButton(
                  onPressed: () {},
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.only(top: 33.0, bottom: 33.0),
                    child: Text(
                      "bottomSheet的内容",
                    ),
                  ),
                ),
              ),
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          foregroundColor: Colors.black, //字体颜色
          backgroundColor: const Color(0xFFFBFBFB), //顶部背景色
          title: const Text('最新新闻',
              style: TextStyle(fontWeight: FontWeight.w300, fontSize: 15)),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.more_horiz), //更多操作
            ),
          ],
        ),
        body: Scrollbar(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      tile(), //标题+作者+关注
                      picture(), //图片
                      articleContent(), // 文章内容
                      statement(), // 版权声明
                    ],
                  ),
                ),
              ), //实现底部固定必需
              bottomFix() //底部固定栏（点赞+收藏+分享）
            ],
          ),
        ) //进度条
        );
  }

  /*标题+作者*/
  Container tile() {
    return Container(
      margin: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(list["title"]!,
              style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                  color: Colors.black)),
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, //主轴(水平方向)两端对齐
              children: [
                Text(list["subtitle"]!,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Colors.grey)),
                TextButton(
                  style: ButtonStyle(
                    minimumSize:
                        MaterialStateProperty.all(const Size(64, 24)), //按钮宽高设置
                    backgroundColor:
                        MaterialStateProperty.all(Colors.blueAccent), //背景颜色
                    foregroundColor:
                        MaterialStateProperty.all<Color>(Colors.white), //字体颜色
                    shape: MaterialStateProperty.all(RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8))), //圆角
                  ), //扁平风格按钮
                  child: const Text('关注'),
                  onPressed: () {},
                ),
              ])
        ],
      ),
    );
  }

  /*图片*/
  Padding picture() {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: Image.network(list["image"]!,
          fit: BoxFit.fill, width: 500, height: 240), // 图片,
    );
  }

  /*文章内容*/
  Padding articleContent() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Text(list["content"]!,
          style: const TextStyle(
              fontWeight: FontWeight.w300, fontSize: 16, color: Colors.black)),
    );
  }

  //数据
  var list = {
    "title": "花皙蔻“国宾级护肤礼”非遗牡丹青花瓷礼盒上市",
    "subtitle": "新众报网",
    "image":
        "https://p4.itc.cn/images01/20230927/cf891225731c48b39e1417f7f593202d.jpeg",
    "content":
        "9月26日，在中秋国庆双节到来之际，花皙蔻非遗新品——牡丹青花瓷限定礼盒将正式发售。匠心独具的东方美学，融合花皙蔻独家创新的牡丹抗老科技，为国人用户送上一份珍贵且“圆满”的护肤礼。非物质文化遗产（简称非遗），是中国文化最富活力及表现力的重要组成，而牡丹文化与青花瓷技艺无疑又是非遗中的璀璨明珠。前者拥有数千年历史，以观赏、诗篇著作及药用、护肤价值而享誉世界；后者则盛于元、明，以流畅的画工和素雅的釉色被称作“陶瓷之王”，是中国人代代相传的审美共识，其中尤以景德镇为主流。把优秀的非遗传统技艺发扬传承，让更多人感受中国文化的魅力——这是花皙蔻品牌创始人北大夫妇的愿景。多年以来，他们专注打造具有东方特色的纯净护肤产品，并致力推广、保护中国文化，此次发售的非遗牡丹青花瓷礼盒将两大非遗元素创新融合，由江西省非遗传承人、景德镇瓷艺大师李海林先生督造，瓶体则采用拉坯、修坯、吹釉、烧制等工艺，将青花瓷艺术品作为盛世美颜护肤品容器，外观以素雅的天青色调，利用层次分明的线条及光照变幻呈现牡丹的瑰丽风姿，两大元素的融合，不仅是中国独特的艺术呈现，更是世界公认的中国符号。同时瓶口镶嵌镀金环，气度雍容，礼盒内衬由花皙蔻主理人小苏亲手题赋，凝练精简的语言阐述花皙蔻研发牡丹抗老、传承东方美学的初心。北大夫妇介绍，非遗牡丹青花瓷限定礼盒来源于一项荣耀“任务”。在今年4月，花皙蔻受邀参加由山东省人民政府主办的《2023世界牡丹大会》，在向国内外专家分享牡丹抗老研究成果之后，同年9月5日，入选为《国际消费全球趋势大会》国宾级护肤礼。这意味着花皙蔻要面向中外政府高层、驻华外交使节等贵宾承担起传播中国文化的重任，让20多个国家的政府官员感受东方独特美学。北大夫妇将青花瓷、牡丹两大中国文化符号融合。内含 “牡丹盛世美颜面霜”及“牡丹盛世美颜眼霜”两款王牌抗老产品，这两款产品上市以来，便一直稳占抖音销量热榜，卓越的抗老功效和舒适的产品体验也历经用户口碑验证。凭借花皙蔻「原料种植-基础研究-配方研发-功效检测-生产制造」的“全产业链”优势，北大夫妇将牡丹抗老专利技术再升级。牡丹盛世美颜面霜以Tri-CR 牡丹生物芯科技（国家发明专利组合成分）直抵肌肤细胞根源，以牡丹超A肽+迅速修护表皮层，实现淡纹塑颜、改善松垮及盈肤亮颜的效果；再凭借重组人源化17型胶原蛋白及玻色因，促进肌肤胶原再生，促进肌肤紧致嘭弹，实现基底膜抗老；“牡丹盛世美眼霜”则是花皙蔻全能抗老细分为到眼部、五官等抗老产品的进阶之作，也是专门为改善眼部浮肿黑眼圈、淡化细纹、以及舒缓修护而量身定制的产品。以牡丹超分子发酵滤液融合玻色因、牡丹复合舒缓因子、七叶树皂苷提取物等活性成分，专攻从内而外的长效改善，通过升级的营养成分和功效促进细胞活力，让眼部无惧年龄，葆持胶原嘭弹、清澈透亮的年轻状态。盛放的牡丹，不仅展示更璀璨的东方美学，也诠释着花皙蔻在国际品牌占据的抗衰老赛道里，以自研牡丹专利技术创新争先的实力。9月5日，非遗牡丹青花瓷限定礼盒亮相北京国家会议中心《国际消费全球趋势大会》会场，惊艳的外形结合北大夫妇的专业讲解，令各国贵宾爱不释手。韩国驻华大使馆商务参赞金至凰在试用“牡丹盛世美颜面霜”后评价：“这是一款非常漂亮且具有中国特色的礼品。”西班牙驻华经济商务参赞方少龙在接受礼物时说道：“我爱它，乳霜质地和香气令人愉悦。”意大利驻华大使馆商务参赞Renzo Lster与北大夫妇进行了愉快交流，在了解到花皙蔻对牡丹的投入研发、牡丹产品在国内的销量及口碑后，他一面惊叹于国人对国货的推崇与信任，另一方面评价这份礼物意义非凡，自己会将它转送给夫人。也从那一刻起，花皙蔻正式升格为“国宾级牡丹护肤礼”，让世界再一次聚焦中国了不起的牡丹成分和璀璨多姿的东方美。"
  };

  /*版权声明*/
  Padding statement() {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Text('版权声明',
          style: TextStyle(
              fontWeight: FontWeight.w600, fontSize: 14, color: Colors.grey)),
    );
  }

  Color buttonColor = Colors.grey; // 初始按钮颜色为蓝色

  void changeButtonColor() {
    setState(() {
      // 在点击按钮时切换按钮颜色为红色
      buttonColor = Colors.red;
    });
  }
  /*底部固定栏（点赞+收藏+分享）*/
  SizedBox bottomFix() {
    return SizedBox(
      width: 500,
      height: 50,
      child: ButtonBar(children: [
        IconButton(
          color: buttonColor,
          icon: const Icon(CupertinoIcons.heart),
          onPressed: changeButtonColor,

        ),
        IconButton(
          color: Colors.grey,
          icon: const Icon(Icons.star_border_outlined),
          onPressed: () {
            // Navigator.push(
            //     context,
            //     MaterialPageRoute(
            //         builder: (context) =>  CupertinoSharePage()));
          },
        ),
        IconButton(
          color: Colors.grey,
          icon: const Icon(Icons.share),
          onPressed: () {
            _showCustomBottomSheet(context);
          },
        ),
      ]),
    );
  }
}

class Third extends StatefulWidget {
  const Third({super.key});

  @override
  State<Third> createState() => _ThirdPage();
}

class _ThirdPage extends State<Third> {
  void _showCustomBottomSheet(BuildContext context) {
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
                child: TextButton(
                  onPressed: () {},
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.only(top: 33.0, bottom: 33.0),
                    child: Text(
                      "bottomSheet的内容",
                    ),
                  ),
                ),
              ),
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          foregroundColor: Colors.black, //字体颜色
          backgroundColor: const Color(0xFFFBFBFB), //顶部背景色
          title: const Text('最新新闻',
              style: TextStyle(fontWeight: FontWeight.w300, fontSize: 15)),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.more_horiz), //更多操作
            ),
          ],
        ),
        body: Scrollbar(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      tile(), //标题+作者+关注
                      picture(), //图片
                      articleContent(), // 文章内容
                      statement(), // 版权声明
                    ],
                  ),
                ),
              ), //实现底部固定必需
              bottomFix() //底部固定栏（点赞+收藏+分享）
            ],
          ),
        ) //进度条
        );
  }

  /*标题+作者*/
  Container tile() {
    return Container(
      margin: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(list["title"]!,
              style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                  color: Colors.black)),
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, //主轴(水平方向)两端对齐
              children: [
                Text(list["subtitle"]!,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Colors.grey)),
                TextButton(
                  style: ButtonStyle(
                    minimumSize:
                        MaterialStateProperty.all(const Size(64, 24)), //按钮宽高设置
                    backgroundColor:
                        MaterialStateProperty.all(Colors.blueAccent), //背景颜色
                    foregroundColor:
                        MaterialStateProperty.all<Color>(Colors.white), //字体颜色
                    shape: MaterialStateProperty.all(RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8))), //圆角
                  ), //扁平风格按钮
                  child: const Text('关注'),
                  onPressed: () {},
                ),
              ])
        ],
      ),
    );
  }

  /*图片*/
  Padding picture() {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: Image.network(list["image"]!,
          fit: BoxFit.fill, width: 500, height: 240), // 图片,
    );
  }

  /*文章内容*/
  Padding articleContent() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Text(list["content"]!,
          style: const TextStyle(
              fontWeight: FontWeight.w300, fontSize: 16, color: Colors.black)),
    );
  }

  //数据
  var list = {
    "title": "【中国有约】泉州与德化瓷：刺桐红遇见“中国白”，海丝故事从这里起航",
    "subtitle": "中国有约",
    "image":
        "http://www.xinhuanet.com/shuhua/20220621/74cd14b2ac0b476298e80f22fff42fa8/2022062174cd14b2ac0b476298e80f22fff42fa8_2022062157007c0135d142c58c09f484ac35438e.jpg",
    "content":
        "中国日报网6月18日泉州电（曹静）宋元中国的海洋商贸中心——泉州，别称“刺桐”，因这一乔木由海贸商人传入后遍植泉州而得名。红色的刺桐花绽放时，一片片花海仿佛“火伞欲烧空”。刺桐随海贸而来，产于泉州德化县的德化白瓷随海贸而去，成为享誉海外的“中国白”。一红一白，讲述着泉州这座城市因海贸而兴起的故事。6月17日，“2023年中国有约国际媒体主题采访活动”第三条路线相约福建，来到泉州的德化县，了解德化瓷的守旧与创新。在德化国际陶瓷艺术城，展柜里的佛像线条流畅，衣袂仿佛随风飘荡，站在展柜前，好像有春风拂面，超凡脱俗。中国崇尚玉，因此在生活中使用的瓷器也极力追求玉器的质感。工作人员介绍说，德化瓷的瓷土，氧化铁含量极低，才能烧出如凝脂冻玉、瓷质致密的白瓷。德化瓷的这些工艺，在明代达到了高峰。德化瓷的另一大特色是瓷雕，融入了雕塑艺术。在德化国际陶瓷艺术城，展品中不乏极致精美作品，连服饰上的流苏都能做到栩栩如生，瓷土通过高温居然烧制出了如此细腻、柔软的质感。更让人赞叹的是，这些作品一体烧成，并不是通过拼凑摆放在一起，彰显德化瓷极致的制瓷技艺。可以说，德化之所以能够产出“中国白”，就是因为当地得天独厚的土质，而且滨临泉州港，得以让德化瓷走出德化，沿着海上丝绸之路走向世界。跟随采访团走访的印度籍自媒体长江（Rajat Jangra）说，印度的英语中对“瓷器”有一个专有名词，叫作“china clay”。长江说这个词也可以用在产自其他地区的瓷器，但也说明，中国瓷器在印度语境已经成为瓷器中的代表。RAI意大利广播电视公司记者安内罗(Aniello Puorto)说，意大利语中的“瓷器”是“Porcellana”，专门表示比较细腻的瓷器，如中国瓷器。安内罗说，参观瓷器作品时，一件展现芭蕾舞者舞姿的作品给他留下了深刻印象。这件作品中，舞者指尖灵动，仿佛是在观众面前起舞。"
  };

  /*版权声明*/
  Padding statement() {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Text('版权声明',
          style: TextStyle(
              fontWeight: FontWeight.w600, fontSize: 14, color: Colors.grey)),
    );
  }
  Color buttonColor = Colors.grey; // 初始按钮颜色为蓝色

  void changeButtonColor() {
    setState(() {
      // 在点击按钮时切换按钮颜色为红色
      buttonColor = Colors.red;
    });
  }

  /*底部固定栏（点赞+收藏+分享）*/
  SizedBox bottomFix() {
    return SizedBox(
      width: 500,
      height: 50,
      child: ButtonBar(children: [
        IconButton(
          color: buttonColor,
          icon: const Icon(CupertinoIcons.heart),
          onPressed: changeButtonColor,

        ),
        IconButton(
          color: Colors.grey,
          icon: const Icon(Icons.star_border_outlined),
          onPressed: () {
            // Navigator.push(
            //     context,
            //     MaterialPageRoute(
            //         builder: (context) =>  CupertinoSharePage()));
          },
        ),
        IconButton(
          color: Colors.grey,
          icon: const Icon(Icons.share),
          onPressed: () {
            _showCustomBottomSheet(context);
          },
        ),
      ]),
    );
  }
}
