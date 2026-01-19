import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_webview_plugin/flutter_webview_plugin.dart';

Color dan = Color.fromARGB(255, 125, 146, 184);

class createPage extends StatefulWidget {
  @override
  createState() => create();
}

class create extends State<createPage> {
  String webviewUrl = '';
  bool isContainerRefreshed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 253, 253, 254),
        ),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              child: Container(
                width: 150,
                height: 150,
                child: Image.asset(
                  'assets/zcn/image/background1.png',
                ),
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                width: 150,
                height: 150,
                child: Image.asset(
                  'assets/zcn/image/background2.png',
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              child: Container(
                width: 150,
                height: 150,
                child: Image.asset(
                  'assets/zcn/image/background3.png',
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 150,
                height: 150,
                child: Image.asset(
                  'assets/zcn/image/background4.png',
                ),
              ),
            ),
            Positioned(
              top: 200,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 256,
                  height: 256,
                  child: isContainerRefreshed
                      ? WebviewScaffold(
                          key: UniqueKey(),
                          url: webviewUrl,
                          withJavascript: true,
                          withLocalStorage: true,
                        )
                      : Container(),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 253, 253, 254),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 470,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 100,
                  height: 100,
                  child: Text('请点击下方按钮来上传您已经准备好的草图'),
                ),
              ),
            ),
            Positioned(
              top: 580,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage(
                        'assets/zcn/image/button.png',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: InkWell(
                    onTap: () {
                      uploadImage();
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void uploadImage() async {
    final picker = ImagePicker();
    final XFile? file = await picker.pickImage(source: ImageSource.gallery);

    if (file != null) {
      var uri = Uri.parse("http://101.43.220.186:8000/upload");
      var request = http.MultipartRequest('POST', uri);

      request.files.add(
        await http.MultipartFile.fromPath(
          'file',
          file.path,
          contentType: MediaType('image', 'jpeg'),
        ),
      );

      var response = await request.send();
      if (response.statusCode == 200) {
        response.stream.transform(utf8.decoder).listen(
          (value) {
            print(value);
            Map<String, dynamic> result = jsonDecode(value);
            print(result['translated_image_url']);
            setState(
              () {
                webviewUrl = result['translated_image_url'];
                isContainerRefreshed = true;
              },
            );
          },
        );
      } else {
        print("Image upload failed.");
      }
    } else {
      print('No image selected.');
    }
  }
}
