import 'package:flutter/material.dart';

class MaterialsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quản lý Nguyên liệu")),
      body: Center(
        child: Text(
          "Danh sách các nguyên liệu sẽ hiển thị ở đây.",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
