import 'package:flutter/material.dart';
//import 'package:permission_handler/permission_handler.dart';
//import 'package:image_picker/image_picker.dart';
import 'dart:io';

class NewPostScreen extends StatefulWidget {
  @override
  _NewPostScreenState createState() => _NewPostScreenState();
}

class _NewPostScreenState extends State<NewPostScreen> {
  String postContent = "";
  String selectedImage = "";

// 请求相机权限并选择图片
// Future<void> selectImage() async { // 请求相机权限
//    var cameraStatus = await Permission.camera.request(); if (cameraStatus.isGranted) { // 用户授予了相机权限，现在可以选择图片
//       final pickedFile = await ImagePicker().getImage(source: ImageSource.gallery); if (pickedFile != null) { setState(() { selectedImage = pickedFile.path; }); } } else { // 如果用户拒绝了权限，提供一个提示
//       if (await Permission.camera.isPermanentlyDenied) { openAppSettings(); } } }

  void submitPost() {
    // 在这里实现提交动态的逻辑，可以将postContent和selectedImage发送到服务器或保存到本地
    // 然后返回到上一个界面或执行其他操作
  }


  void selectImage() {
    // 在这里实现提交动态的逻辑，可以将postContent和selectedImage发送到服务器或保存到本地
    // 然后返回到上一个界面或执行其他操作
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("发布动态"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              onChanged: (text) {
                setState(() {
                  postContent = text;
                });
              },
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "写下你的动态...",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16.0),
            if (selectedImage.isNotEmpty)
              Image.network(
                selectedImage,
                width: double.infinity,
                height: 200.0,
                fit: BoxFit.cover,
              ),
            TextButton(
              onPressed: selectImage,
              child: Text("选择图片"),
            ),
            SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: submitPost,
              child: Text("发布动态"),
            ),
          ],
        ),
      ),
    );
  }
}


