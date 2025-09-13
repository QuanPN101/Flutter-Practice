import 'package:flutter/material.dart';
import 'dart:async';

import 'package:phannhatquan_21t1020896_nhom7/service/firebase_service.dart'; // Để sử dụng Timer

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

final FirebaseService _firebaseService = FirebaseService();

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    // Tạo Timer để chuyển ảnh mỗi 3 giây
    _timer = Timer.periodic(Duration(seconds: 3), (timer) {
      setState(() {
        _currentPage = _currentPage == 0 ? 1 : 0;
      });
      _pageController.animateToPage(
        _currentPage,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    super.dispose();
    _timer.cancel(); // Hủy bỏ timer khi widget bị dispose
    _pageController.dispose(); // Hủy bỏ controller khi không còn sử dụng
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(300.0), // Thay đổi chiều cao ở đây
        child: AppBar(
          backgroundColor: Colors.white,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                    'assets/images/con_ran.png'), // Đường dẫn đến hình ảnh con rắn
                fit: BoxFit.cover, // Ảnh sẽ phủ toàn bộ không gian của AppBar
              ),
            ),
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundImage: AssetImage(
                        'assets/images/no-avatar.png'), // Thay bằng ảnh thực tế
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Quản lý hệ thống',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Admin',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.list_alt),
              title: Text('Danh sách đơn hàng'),
              onTap: () {
                Navigator.pushNamed(context, '/orders');
              },
            ),
            ListTile(
              leading: Icon(Icons.inventory),
              title: Text('Danh sách nguyên liệu'),
              onTap: () {
                Navigator.pushNamed(context, '/materials');
              },
            ),
            ListTile(
              leading: Icon(Icons.bar_chart),
              title: Text('Thống kê doanh thu'),
              onTap: () {
                Navigator.pushNamed(context, '/statistics');
              },
            ),
            ListTile(
              leading: Icon(Icons.info),
              title: Text('Giới thiệu'),
              onTap: () {
                Navigator.pushNamed(context, '/about');
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Đăng xuất'),
              onTap: () {
                _firebaseService.logout(context);
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: PageView(
          controller: _pageController,
          children: [
            // Ảnh 1
            Image.asset(
              'assets/images/1.png', // Đường dẫn đến ảnh 1
              fit: BoxFit.cover,
            ),
            // Ảnh 2
            Image.asset(
              'assets/images/2.png', // Đường dẫn đến ảnh 2
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }
}
