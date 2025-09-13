import 'package:flutter/material.dart';

class AboutUsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Giới thiệu về chúng tôi")),
      body: Center(
        child: Text(
          "Thông tin về công ty và đội ngũ sẽ hiển thị ở đây.",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
