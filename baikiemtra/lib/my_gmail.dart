import 'package:flutter/material.dart';
import 'my_email.dart';
import 'my_messenger.dart';
import 'my_meeting.dart';
import 'my_drawer.dart';

class MyGmail extends StatefulWidget {
  @override
  State<MyGmail> createState() => _MyGmailState();
}

class _MyGmailState extends State<MyGmail> {
  int selectIndex = 0;

  List<Widget> _screens = [
    MyEmail(),
    MyMessenger(),
    MyMeeting(),
  ];

  List<AppBar> _appBars = [
    AppBar(
      toolbarHeight: 60,
      elevation: 8,
      backgroundColor: const Color.fromARGB(255, 223, 223, 223),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      title: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Tìm trong thư",
                border: InputBorder.none,
                hintStyle: TextStyle(color: Colors.black),
              ),
              style: TextStyle(color: Colors.white),
            ),
          ),
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              // Xử lý hành động tìm kiếm
            },
          ),
        ],
      ),
    ),
    AppBar(
      toolbarHeight: 60,
      elevation: 8,
      backgroundColor: const Color.fromARGB(255, 223, 223, 223),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      title: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Tìm kiếm trong cuộc trò chuyện",
                border: InputBorder.none,
                hintStyle: TextStyle(color: Colors.black),
              ),
              style: TextStyle(color: Colors.white),
            ),
          ),
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              // Xử lý hành động tìm kiếm
            },
          ),
        ],
      ),
    ),
    AppBar(
      toolbarHeight: 60,
      elevation: 8,
      backgroundColor: const Color.fromARGB(255, 223, 223, 223),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      title: Center(
        child: Text("Họp mặt"),
      ),
      actions: [
        Container(
          margin: EdgeInsets.only(right: 20), // Khoảng cách từ bên phải
          width: 30, // Chiều rộng của Container
          height: 30, // Chiều cao của Container
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 34, 116, 120), // Màu nền của Container
            shape: BoxShape.circle, // Để tạo hình tròn
          ),
          child: Center(
            child: Text(
              "Q", // Chữ muốn hiển thị
              style: TextStyle(
                color: Colors.black, // Màu chữ
                fontSize: 18, // Kích thước chữ
                fontWeight: FontWeight.bold, // Đặt chữ đậm
              ),
            ),
          ),
        )
      ],
    )
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(31, 120, 0, 0),
      appBar: _appBars[selectIndex],
      drawer: MyDrawer(),
      body: _screens[selectIndex],
      bottomNavigationBar: MyBottom(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child:
            Icon(Icons.edit, color: const Color.fromARGB(255, 114, 114, 114)),
        backgroundColor: const Color.fromARGB(255, 213, 213, 213),
      ),
    );
  }

  Widget MyBottom() {
    return BottomNavigationBar(
      currentIndex: selectIndex,
      selectedItemColor: const Color.fromARGB(255, 246, 162, 162),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.email_outlined),
          label: "Email",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.messenger_outline_outlined),
          label: "Messenger",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.photo_camera_front),
          label: "Meeting",
        ),
      ],
      onTap: (int index) {
        setState(() {
          selectIndex = index; // Cập nhật chỉ mục của màn hình hiện tại
        });
      },
    );
  }
}
