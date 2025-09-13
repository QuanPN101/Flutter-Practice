import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key});
  String avt =
      "https://ik.imagekit.io/tvlk/blog/2023/12/352521770_6922050131-1024x768.jpg?tr=dpr-2,w-675";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          greedy("Quan Hang M", Colors.blue, Colors.white),
          flashCard(avt, "Cung đình Huế"),
          flag(),
          greedy("Quan lua ga", Colors.blue, Colors.white),
          flag(),
          flag(),
        ],
      ),
    );
  }

  Widget flashCard(String bgUrl, String str) {
    return Container(
      height: 300,
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(
          image: DecorationImage(
              opacity: 0.6, fit: BoxFit.cover, image: NetworkImage(bgUrl)),
          color: const Color.fromARGB(255, 20, 63, 205),
          borderRadius: BorderRadius.circular(20)),
      child: Center(
          child: Text(
        str,
        style: TextStyle(shadows: [
          BoxShadow(
              color: Color.fromARGB(255, 124, 38, 38),
              offset: Offset(4, 4),
              blurRadius: 20)
        ], color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold),
      )),
    );
  }

  Widget greedy(String str, Color bg, Color fg) {
    return Container(
      height: 300,
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.black, offset: Offset(4, 4))],
          borderRadius: BorderRadius.circular(30),
          color: bg),
      child: Center(
        child: Text(
          str,
          style:
              TextStyle(color: fg, fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget flag() {
    return Container(
      margin: EdgeInsets.all(50),
      decoration: BoxDecoration(color: Colors.red),
      child: Center(
          child: Icon(
        Icons.star,
        color: Colors.yellow,
        size: 300,
      )),
    ); // không cần dữ liệu trả về nhưng nên có.
  }
}
// cbi list lớp học ở classroom