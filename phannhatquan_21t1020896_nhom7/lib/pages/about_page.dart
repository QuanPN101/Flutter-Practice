import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Giới thiệu về ứng dụng'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              'assets/images/1.png', // Hình ảnh banner giới thiệu
              height: 250,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Chào mừng bạn đến với ứng dụng quản lý đơn hàng và nguyên liệu bánh chưng!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Ứng dụng của chúng tôi được thiết kế để giúp bạn dễ dàng quản lý các đơn hàng bánh chưng, theo dõi nguyên liệu cần thiết và đảm bảo chất lượng sản phẩm tối ưu. Với giao diện đơn giản và dễ sử dụng, bạn có thể:',
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: 8),
                  ListTile(
                    leading: Icon(Icons.check_circle, color: Colors.green),
                    title: Text('Quản lý đơn hàng hiệu quả.'),
                  ),
                  ListTile(
                    leading: Icon(Icons.check_circle, color: Colors.green),
                    title: Text('Theo dõi nguyên liệu và số lượng tồn kho.'),
                  ),
                  ListTile(
                    leading: Icon(Icons.check_circle, color: Colors.green),
                    title: Text('Thống kê và phân tích doanh thu.'),
                  ),
                  ListTile(
                    leading: Icon(Icons.check_circle, color: Colors.green),
                    title: Text('Quản lý nguyên liệu bánh chưng dễ dàng.'),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Ứng dụng sẽ giúp bạn tiết kiệm thời gian và tối ưu hóa quy trình sản xuất bánh chưng. Hãy bắt đầu khám phá ngay hôm nay!',
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
