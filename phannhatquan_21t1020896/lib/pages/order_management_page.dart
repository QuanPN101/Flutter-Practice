import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  // Danh sách khách hàng order mẫu
  final List<Map<String, String>> orders = [
    {
      'soThuTu': '1',
      'ten': 'Nguyễn Văn A',
      'soDienThoai': '0123456789',
      'soLuong': '5',
    },
    {
      'soThuTu': '2',
      'ten': 'Trần Thị B',
      'soDienThoai': '0987654321',
      'soLuong': '3',
    },
    {
      'soThuTu': '1',
      'ten': 'Nguyễn Văn A',
      'soDienThoai': '0123456789',
      'soLuong': '5',
    },
    {
      'soThuTu': '2',
      'ten': 'Trần Thị B',
      'soDienThoai': '0987654321',
      'soLuong': '3',
    },
    {
      'soThuTu': '1',
      'ten': 'Nguyễn Văn A',
      'soDienThoai': '0123456789',
      'soLuong': '5',
    },
    {
      'soThuTu': '2',
      'ten': 'Trần Thị B',
      'soDienThoai': '0987654321',
      'soLuong': '3',
    },
    {
      'soThuTu': '1',
      'ten': 'Nguyễn Văn A',
      'soDienThoai': '0123456789',
      'soLuong': '5',
    },
    {
      'soThuTu': '2',
      'ten': 'Trần Thị B',
      'soDienThoai': '0987654321',
      'soLuong': '3',
    },
    // Thêm các khách hàng khác ở đây
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Danh sách đơn hàng'),
      ),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: ListTile(
              contentPadding: EdgeInsets.all(15),
              leading: CircleAvatar(
                child: Text(order['soThuTu']!),
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
              ),
              title: Text(
                order['ten']!,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${order['soDienThoai']}'),
                  Text('${order['soLuong']} cái'),
                ],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.remove_red_eye, color: Colors.blue),
                    onPressed: () {
                      // Mở trang chi tiết
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OrderDetailScreen(order: order),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.edit, color: Colors.orange),
                    onPressed: () {
                      // Hành động chỉnh sửa
                      print('Chỉnh sửa ${order['ten']}');
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      // Hành động xóa
                      print('Xóa ${order['ten']}');
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Màn hình chi tiết đơn hàng
class OrderDetailScreen extends StatelessWidget {
  final Map<String, String> order;

  OrderDetailScreen({required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chi tiết đơn hàng'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Số thứ tự: ${order['soThuTu']}',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Tên: ${order['ten']}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 10),
            Text(
              'Số điện thoại: ${order['soDienThoai']}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 10),
            Text(
              'Số lượng: ${order['soLuong']}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Quay lại danh sách đơn hàng
                Navigator.pop(context);
              },
              child: Text('Quay lại'),
            ),
          ],
        ),
      ),
    );
  }
}
