import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Giới thiệu'),
      ),
      body: Center(child: Text('Nội dung giới thiệu')),
    );
  }
}
