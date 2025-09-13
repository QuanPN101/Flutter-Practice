import 'dart:math';
import 'package:baikiemtra/entity/email.dart';
import 'package:baikiemtra/untils/api_service.dart';
import 'package:flutter/material.dart';

class MyEmail extends StatefulWidget {
  const MyEmail({super.key});

  @override
  State<MyEmail> createState() => _MyEmailState();
}

class _MyEmailState extends State<MyEmail> {
  late Future<List<Email>> lsEmail;

  @override
  void initState() {
    super.initState();
    lsEmail = ApiService.getAllEmail();
  }

  @override
  Widget build(BuildContext ctxt) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        children: listEmail.map((e) => itemEmail(context, e)).toList(),
      ),
    );
  }

  // Widget myListView(List<Email> ls) {
  //   return ListView(
  //     children: ls.map((e) => myItem(e)).toList(),
  //   );
  // }

  // Widget myItem(Email p) {
  //   return Text('kjsad');
  // }

  Color getRandomColor() {
    Random random = Random();
    return Color.fromARGB(
      255,
      random.nextInt(256), // Red
      random.nextInt(256), // Green
      random.nextInt(256), // Blue
    );
  }

  String getRandomLetter() {
    Random random = Random();
    // Mảng các chữ cái (chữ hoa A-Z)
    const letters = '123456789';
    // Lấy một chỉ số ngẫu nhiên trong dãy chữ cái
    return letters[random.nextInt(letters.length)];
  }

  Widget itemEmail(BuildContext context, Email email) {
    return Card(
      color: Colors.white,
      elevation: 4.0, // Hiệu ứng đổ bóng nhẹ
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0), // Bo tròn góc Card
      ),
      margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0), // Căn lề
      child: Padding(
        padding: EdgeInsets.all(8.0), // Khoảng cách bên trong Card
        child: ListTile(
          leading: Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 109, 109, 109),
              shape: BoxShape.circle,
            ),
            child: Center(
                child: Text(
              "${getRandomLetter()}",
              style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            )),
          ),
          title: Text(
            "Phan Nhat Quan",
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(255, 97, 97, 97),
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "0984321864",
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  color: const Color.fromARGB(255, 126, 126, 126),
                ),
              ),
              Text(
                "Số lượng : 3 cái",
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  color: const Color.fromARGB(255, 126, 126, 126),
                ),
              ),
            ],
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "300.000đ",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: const Color.fromARGB(255, 126, 126, 126),
                ),
              ),
              Icon(
                Icons.remove_red_eye_outlined,
                color: const Color.fromARGB(255, 150, 222, 255),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
