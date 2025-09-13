import 'package:flutter/material.dart';

class MyTest extends StatefulWidget {
  MyTest({super.key});

  @override
  State<MyTest> createState() => _MyTestState();
}

class _MyTestState extends State<MyTest> {
  int selectIndex = 0;

  List<Widget> _screens = [
    MyEmail(),
    MyMessenger(),
    MyMeeting(),
  ];

  List<AppBar> _appBars = [
    AppBar(title: Center(child: Text("Email"))),
    AppBar(title: Center(child: Text("Messenger"))),
    AppBar(title: Center(child: Text("Meeting"))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBars[selectIndex], // AppBar tùy chỉnh cho từng trang
      drawer: MyDrawer(),
      body: _screens[selectIndex], // Chuyển đổi màn hình
      bottomNavigationBar: MyBottom(),
    );
  }

  // BottomNavigationBar
  Widget MyBottom() {
    return BottomNavigationBar(
      currentIndex: selectIndex,
      selectedItemColor: Colors.red,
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

  // Drawer
  Widget MyDrawer() {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            child: Container(
              alignment: Alignment.centerLeft,
              child: Text("Google Meet"),
            ),
          ),
          item(Icon(Icons.settings), Text("Cài đặt")),
          item(Icon(Icons.privacy_tip), Text("Quyền riêng tư")),
          item(Icon(Icons.help), Text("Trợ giúp")),
          item(Icon(Icons.feedback), Text("Phản hồi")),
        ],
      ),
    );
  }

  // Drawer item
  Widget item(Icon icon, Text text) {
    return ListTile(
      leading: icon,
      title: text,
      onTap: () => null, // Có thể thêm hành động cho các mục này
    );
  }
}

class MyEmail extends StatelessWidget {
  @override
  Widget build(BuildContext ctxt) {
    return Center(
      child: Text("My Email", style: TextStyle(fontSize: 24)),
    );
  }
}

class MyMessenger extends StatelessWidget {
  @override
  Widget build(BuildContext ctxt) {
    return Center(
      child: Text("Messenger", style: TextStyle(fontSize: 24)),
    );
  }
}

class MyMeeting extends StatelessWidget {
  @override
  Widget build(BuildContext ctxt) {
    return Center(
      child: Text("Meeting", style: TextStyle(fontSize: 24)),
    );
  }
}

Widget ListBottom_Meeting() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 3),
          decoration: BoxDecoration(
              color: Colors.blue,
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(30)),
          child: TextButton(
            onPressed: () => null,
            child: Text('Cuộc họp mới', style: TextStyle(color: Colors.white)),
          )),
      Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 3),
        decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(30)),
        child: TextButton(
            onPressed: () => null,
            child: Text('Tham gia cuộc họp',
                style: TextStyle(color: Colors.blue))),
      ),
    ],
  );
}
