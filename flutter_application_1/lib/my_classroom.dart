import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/entity/classroom.dart';

class Myclassroom extends StatelessWidget {
  Myclassroom({super.key});
  String urlBg =
      "https://media.idownloadblog.com/wp-content/uploads/2024/09/iPhone-16-Natural-Titanium-wallpaper.jpeg";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: listClassroom.map((r) {
          return item(r);
        }).toList(),
      ),
    );
  }

  Color getRandomColor() {
    Random random = new Random();
    return Color.fromARGB(
        255, random.nextInt(255), random.nextInt(255), random.nextInt(255));
  }

  Widget item(Classroom room) {
    return Container(
      margin: EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 10),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            opacity: 0.8,
            image: NetworkImage(room.bgURL),
          ),
          color: getRandomColor(),
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(20),
            bottomLeft: Radius.circular(20),
          )),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment
                  .start, // vì coloum là hướng phụ nên dùng cross // main là hướng chính của row
              children: [
                Text(
                  "[${room.semester}]${room.subject}",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text("${room.id}",
                    style: TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.bold,
                    )),
                SizedBox(
                  height: 50,
                ), //giãn
                Text("${room.totalStudent}",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    )),
              ],
            ),
          ),
          Icon(Icons.more_horiz)
        ],
      ),
    );
  }
}
