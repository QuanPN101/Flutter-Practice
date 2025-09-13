import 'package:flutter/material.dart';
import 'package:test02/page/order_page.dart';
import 'materials_page.dart';
import 'revenue_page.dart';
import 'about_us_page.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Quản lý hệ thống"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            _buildFeatureTile(
              context,
              icon: Icons.shopping_cart,
              label: "Quản lý Đơn hàng",
              color: Colors.blue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => OrdersPage()),
                );
              },
            ),
            _buildFeatureTile(
              context,
              icon: Icons.inventory,
              label: "Quản lý Nguyên liệu",
              color: Colors.green,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MaterialsPage()),
                );
              },
            ),
            _buildFeatureTile(
              context,
              icon: Icons.bar_chart,
              label: "Thống kê Doanh thu",
              color: Colors.orange,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => RevenuePage()),
                );
              },
            ),
            _buildFeatureTile(
              context,
              icon: Icons.info,
              label: "Giới thiệu về chúng tôi",
              color: Colors.purple,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AboutUsPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureTile(BuildContext context,
      {required IconData icon,
      required String label,
      required Color color,
      required Function() onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 5,
        color: color.withOpacity(0.2),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: color),
            SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
