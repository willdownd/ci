import 'package:ci/yx/search/search.dart';

import 'package:flutter/material.dart';

class SearchBar extends StatefulWidget {
  const SearchBar({super.key});

  @override
  State<SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<SearchBar> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: (){
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => SearchPage()));
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 3.0),
          margin: const EdgeInsets.symmetric(horizontal: 25.0),
          height: 50,
          width: 330, // 搜索框宽度
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18), // 圆角
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2), // 阴影颜色
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: const Offset(0, 3), // 阴影偏移
                )
              ]),
          child: TextField(
            decoration: InputDecoration(
              hintText: '找一找', // 提示文本
              hintStyle: const TextStyle(color: Colors.grey), // 提示文本颜色
              prefixIcon: const Icon(Icons.search, color: Colors.grey), // 搜索图标
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18), // 圆角
                borderSide: BorderSide.none, // 去除边框线
              ),
              filled: true,
              fillColor: Colors.white, // 背景颜色
            ),
          ),
        ));
  }
}
