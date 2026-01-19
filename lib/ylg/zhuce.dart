import 'package:ci/zcn/whole/main.dart';
import 'package:flutter/material.dart';

class zhuce extends StatefulWidget {
  static String tag = "zhuce";

  @override
  State<zhuce> createState() => _zhuceState();
}

class _zhuceState extends State<zhuce> {
  @override
  Widget build(BuildContext context) {
    return RegisterScreen();
  }
}

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 125, 146, 184),
        title: Text('注册'),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: '昵称:',
              ),
            ),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: '电子邮件:',
              ),
            ),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: '密码:',
              ),
            ),
            SizedBox(
              height: 20.0,
            ),
            Material(
              borderRadius: BorderRadius.circular(20.0), // 圆角度
              child: MaterialButton(
                color: Color.fromARGB(255, 111, 142, 199),
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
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
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '注册',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20.0,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
