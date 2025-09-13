import 'package:flutter/material.dart';

class MyPlace extends StatefulWidget {
  MyPlace({super.key});

  @override
  State<MyPlace> createState() => _MyPlaceState();
}

class StatefulWidget {
}

class _MyPlaceState extends State<MyPlace> {
  bool likeStatus = true;
  int countLike = 41;
  String bannerURL =
      "https://ik.imagekit.io/tvlk/blog/2023/12/352521770_6922050131-1024x768.jpg?tr=dpr-2,w-675";

  String content =
      "Kinh thành Huế tọa lạc phía Bắc sông Hương, trên địa phận của bốn phường: Đông Ba, Tây Lộc, Thuận Hòa, Thuận Lộc thuộc thành phố Huế. Phía Nam tòa thành giáp với đường Trần Hưng Đạo, đường Lê Duẩn; phía Bắc giáp với đường Tăng Bạt Hổ, Đào Duy Anh; phía Đông giáp đường Phan Đăng Lưu, Huỳnh Thúc Kháng và phía Tây giáp đường Lê Duẩn. ";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [Banner(bannerURL), Header(), buttons(), Description()],
      ),
    );
  }

  Widget Banner(bannerURL) {
    return Container(
      height: 450,
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover, image: NetworkImage(bannerURL))),
    );
  }

  Widget Header() {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 40, bottom: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Kinh thành Huế",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Thừa Thiên Huế",
                style:
                    TextStyle(color: const Color.fromARGB(255, 128, 110, 110)),
              )
            ],
          ),
          Row(
            children: [
              InkWell(
                  onTap: () {
                    setState(() {
                      if (likeStatus)
                        countLike -= 1;
                      else
                        countLike += 1;
                      likeStatus = !likeStatus;
                    });
                  },
                  child: Icon(
                    Icons.star,
                    color: likeStatus ? Colors.red : Colors.black54,
                  )),
              Text("${countLike}"),
            ],
          )
        ],
      ),
    );
  }

  Widget buttons() {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 40, bottom: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          buttonActivity(Icons.phone, "CALL"),
          buttonActivity(Icons.place, "ROUTE"),
          buttonActivity(Icons.share, "SHARE")
        ],
      ),
    );
  }

  Column buttonActivity(IconData icondata, String str) {
    return Column(
      children: [
        Icon(
          icondata,
          color: Colors.blue,
        ),
        Text(
          str,
          style: TextStyle(color: Colors.blue),
        ),
      ],
    );
  }

  Widget Description() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Center(child: Text("${content}")),
    );
  }
}
