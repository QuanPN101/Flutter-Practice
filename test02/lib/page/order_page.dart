import 'package:flutter/material.dart';

class OrdersPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quản lý Đơn hàng")),
      body: Center(
        child: Text(
          "Danh sách các đơn hàng sẽ hiển thị ở đây.",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
