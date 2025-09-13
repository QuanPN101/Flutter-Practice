import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            child: Container(
              alignment: Alignment.centerLeft,
              child: Text("Gmail"),
            ),
          ),
          item(Icon(Icons.all_inbox), Text("Tất cả hộp thư")),
          item(Icon(Icons.mail), Text("Hộp thư đến")),
          item(Icon(Icons.label_important), Text("Quan trọng")),
          item(Icon(Icons.send), Text("Đã gửi")),
          item(Icon(Icons.drafts), Text("Thư nháp")),
        ],
      ),
    );
  }

  Widget item(Icon icon, Text text) {
    return ListTile(
      leading: icon,
      title: text,
      onTap: () => null, // Có thể thêm hành động cho các mục này
    );
  }
}
