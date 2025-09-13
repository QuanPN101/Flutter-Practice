import 'package:flutter/material.dart';

class MyMeeting extends StatefulWidget {
  @override
  State<MyMeeting> createState() => _MyMeetingState();
}

class _MyMeetingState extends State<MyMeeting> {
  int currentPage = 0;
  int selectIndex = 0;
  final PageController _pageController = PageController();
  String content0 =
      "Nhấp vào cuộc họp mới để nhận một đường liên kết mà bạn có thể gửi cho những người mình muốn họp cùng";
  String content1 =
      "Không ai bên ngoài tổ chức của bạn có thể tham gia cuộc họp trừ phi người tổ chức mời hoặc cho phép";

  @override
  Widget build(BuildContext ctxt) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: PageView(
        controller: _pageController,
        onPageChanged: (int index) {
          setState(() {
            selectIndex = index;
          });
        },
        children: [
          Container(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                ListButton(),
                Expanded(child: MyPageView()),
                Indicator(2, currentPage)
              ],
            ),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add), // Dấu cộng
        backgroundColor: Colors.purple, // Màu nền
      ),
    );
  }

  Widget MyPageView() {
    return PageView(
      onPageChanged: (value) {
        setState(() {
          currentPage = value;
        });
      },
      children: List.generate(2, (index) => MyPageViewItem(index)),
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
              "Ảnh",
              style: TextStyle(fontSize: 50, color: Colors.white),
            ),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Text(
          index == 0
              ? "Nhận đường liên kết bạn có thể chia sẻ"
              : "Cuộc họp luôn an toàn",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Text(
          index == 0 ? "${content0}" : "${content1}",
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
}
