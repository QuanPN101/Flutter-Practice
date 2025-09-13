import 'package:flutter/material.dart';

class RevenuePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Thống kê Doanh thu")),
      body: Center(
        child: Text(
          "Biểu đồ và báo cáo doanh thu sẽ hiển thị ở đây.",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
