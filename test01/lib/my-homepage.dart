import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key});
  String avt = "null";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          flagCard(avt, "Xin chao dhkh"),
          flag(),
          greedy("Xin chào đhkh", const Color.fromARGB(255, 110, 243, 161),
              Colors.blue),
          flag(),
          greedy("Xin chào the gioi", const Color.fromARGB(255, 138, 167, 247),
              const Color.fromARGB(255, 119, 255, 101)),
        ],
      ),
    );
  }

  Widget greedy(String str, Color bg, Color fg) {
    return Container(
        height: 300,
        margin: EdgeInsets.all(50),
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.grey, offset: Offset(4, 4))],
          borderRadius: BorderRadius.circular(30),
          color: bg,
        ),
        child: Center(
            child: Text(
          str,
          style: TextStyle(color: fg, fontWeight: FontWeight.bold),
        )));
  }

  Widget flag() {
    return Container(
      margin: EdgeInsets.all(50),
      height: 300,
      decoration: BoxDecoration(color: Colors.red),
      child: Center(
          child: Icon(
        Icons.star,
        color: Colors.yellow,
        size: 300,
      )),
    ); // không cần dữ liệu trả về nhưng nên có.
  }

  Widget flagCard(String bgUrl, String str) {
    return Container(
        height: 300,
        decoration: BoxDecoration(
            color: const Color.fromARGB(255, 102, 182, 235),
            image:
                DecorationImage(fit: BoxFit.cover, image: NetworkImage(bgUrl))),
        child: Center(
          child: Text(
            str,
            style: TextStyle(shadows: [
              BoxShadow(
                  color: const Color.fromARGB(31, 131, 97, 253),
                  offset: Offset(2, 2),
                  blurRadius: 5)
            ], color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ));
  }
}
