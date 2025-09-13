import 'package:flutter/material.dart';
import 'dart:async'; // Để sử dụng Timer

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    // Tạo Timer để chuyển ảnh mỗi 3 giây
    Timer.periodic(Duration(seconds: 3), (timer) {
      if (_currentPage == 0) {
        _currentPage = 1;
      } else {
        _currentPage = 0;
      }
      _pageController.animateToPage(
        _currentPage,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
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
                        'assets/profile.jpg'), // Thay bằng ảnh thực tế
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
                    'example@email.com',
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
                Navigator.pushReplacementNamed(context, '/login');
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

  @override
  void dispose() {
    super.dispose();
    _pageController
        .dispose(); // Đừng quên dispose controller khi không còn sử dụng
  }
}
