import 'package:flutter/material.dart';

class MaterialsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Danh sách nguyên liệu'),
      ),
      body: Center(child: Text('Nội dung danh sách nguyên liệu')),
    );
  }
}
