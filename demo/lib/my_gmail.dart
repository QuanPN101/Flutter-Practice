import 'package:flutter/material.dart';

class MyGmail extends StatefulWidget {
  MyGmail({super.key});

  @override
  State<MyGmail> createState() => _MyGmailState();
}

class MyEmail extends StatelessWidget {
  MyEmail({super.key});
  @override
  Widget build(BuildContext ctxt) {
    return new Scaffold(
      appBar: _MyGmailState().MyAppBar(),
      drawer: _MyGmailState().MyDrawer(),
      body: new Text("My Email"),
    );
  }
}

class MyMessenger extends StatelessWidget {
  @override
  Widget build(BuildContext ctxt) {
    return new Scaffold(
      appBar: _MyGmailState().MyAppBar(),
      drawer: _MyGmailState().MyDrawer(),
    );
  }
}

class _MyGmailState extends State<MyGmail> {
  int currentPage = 0;
  int selectIndex = 0;
  String content =
      "Còn Công ty cổ phần dệt may Liên Phương đang tuyển dụng 50 công nhân may ủi và khoảng 40 người lao động làm ở các vị trí khác " +
          "như thợ dệt, vận hành máy, kiểm tra và sửa lỗi vải... Đại diện công ty này cho biết, từ nay đến cuối năm do lượng đơn hàng tăng" +
          " nên công ty tăng cường tuyển dụng người lao động, công ty cũng có đào tạo cho người lao động chưa có kinh nghiệm làm việc.";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        bottomNavigationBar: MyBottom(),
        appBar: MyAppBar(),
        drawer: MyDrawer(),
        body: getBody());
  }

  Widget getBody() {
    if (this.selectIndex == 0) {
      return Center(child: Text("Email"));
    } else if (this.selectIndex == 1) {
      return Center(child: Text("Messenger"));
    } else {
      return Column(
        children: [
          ListButton(),
          Expanded(child: MyPageView()), // Phần còn lại chiếm hết không gian
          Indicator(5, currentPage),
        ],
      );
    }
  }

  Widget MyPageView() {
    return PageView(
      onPageChanged: (value) {
        setState(() {
          currentPage = value;
        });
      },
      children: List.generate(5, (index) => MyPageViewItem(index)),
    );
  }

  Widget MyPageViewItem(int index) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
          child: Center(
            child: Text(
              "${index}",
              style: TextStyle(fontSize: 50, color: Colors.white),
            ),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Text(
          "Cuộc họp luôn an toàn",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(
          height: 10,
        ),
        Text(
          "${content}",
          textAlign: TextAlign.center,
        )
      ],
    );
  }

  Widget Indicator(int length, int currentPage) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
          length,
          (index) => Container(
                width: 10,
                height: 10,
                margin: EdgeInsets.symmetric(horizontal: 1),
                decoration: BoxDecoration(
                    color: currentPage == index ? Colors.blue : Colors.grey,
                    shape: BoxShape.circle),
              )),
    );
  }

  Widget ListButton() {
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
              child:
                  Text('Cuộc họp mới', style: TextStyle(color: Colors.white)),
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

  Widget MyBottom() {
    return BottomNavigationBar(
      currentIndex: this.selectIndex,
      selectedItemColor: Colors.red,
      items: [
        BottomNavigationBarItem(
            icon: Icon(Icons.email_outlined), label: "Email"),
        BottomNavigationBarItem(
            icon: Icon(Icons.messenger_outline_outlined), label: "Messenge"),
        BottomNavigationBarItem(
            icon: Icon(Icons.photo_camera_front), label: "Meeting"),
      ],
      onTap: (int index) {
        setState(() {
          this.selectIndex = index;
        });
        if (selectIndex == 0) {
          Navigator.push(
              context, MaterialPageRoute(builder: (content) => MyEmail()));
        } else if (selectIndex == 1) {
          Navigator.push(
              context, MaterialPageRoute(builder: (content) => MyMessenger()));
        } else {
          Navigator.push(
              context, MaterialPageRoute(builder: (content) => MyMessenger()));
        }
      },
    );
  }

  Widget MyDrawer() {
    return Drawer(
      child: Container(
        child: Column(
          children: [
            DrawerHeader(
              child: Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Google Meet",
                ),
              ),
            ),
            item(Icon(Icons.settings), Text("Cài đặt")),
            item(Icon(Icons.privacy_tip), Text("Quyền riêng tư")),
            item(Icon(Icons.help), Text("Trợ giúp")),
            item(Icon(Icons.feedback), Text("Phản hồi")),
          ],
        ),
      ),
    );
  }

  Widget item(Icon icon, Text text) {
    return IconButton(
        onPressed: () => null,
        icon: Padding(
          padding: EdgeInsets.only(left: 20),
          child: Row(
            children: [
              icon,
              Padding(
                padding: EdgeInsets.only(left: 20),
                child: text,
              )
            ],
          ),
        ));
  }

  AppBar MyAppBar() {
    return AppBar(
      title: Center(
        child: Text("Họp mặt"),
      ),
      actions: [
        Container(
          margin: EdgeInsets.only(right: 20),
          width: 30,
          height: 30,
          decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
        )
      ],
    );
  }
}
