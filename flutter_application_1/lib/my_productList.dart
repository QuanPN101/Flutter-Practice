

import 'package:flutter/material.dart';
import 'package:flutter_application_1/entity/product.dart';
import 'package:flutter_application_1/entity/shoppingcart.dart';

class MyProductList extends StatefulWidget {
  MyProductList({super.key});

  @override
  State<MyProductList> createState() => _MyProductListState();
}

class _MyProductListState extends State<MyProductList> {
  double boxSize = 50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => null,
          icon: Icon(
            Icons.home,
            color: Colors.white,
          ),
        ),
        title: Center(
          child: Text(
            "PRODUCT LIST",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Stack(
              children: [
                IconButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, "/shopping_cart"),
                  icon: Icon(Icons.shopping_cart),
                ),
                spc.items.length == 0 ? SizedBox.shrink() : redPoint()
              ],
            ),
          )
        ],
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        children: listProduct.map((e) => item(context, e)).toList(),
      ),
    );
  }

  Positioned redPoint() {
    return Positioned(
      top: 5,
      right: 0,
      child: Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          color: Colors.red,
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  Widget item(BuildContext context, Product p) {
    return Card(
      child: ListTile(
        leading: Container(
          height: boxSize,
          width: boxSize,
          decoration: BoxDecoration(
              color: p.avtColor,
              image: DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage(
                    "https://png.pngtree.com/png-clipart/20230414/original/pngtree-red-apple-fruit-realistic-transparent-png-image_9057112.png"),
              )),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            itemText("Name", "${p.name}"),
            itemText("Unit", "${p.unit}"),
            itemText("Price", "${p.price}\$"),
          ], // theem \ để co thể thêm tiền
        ),
        trailing: ElevatedButton(
            onPressed: () {
              setState(() {
                spc.add(p);
              });
              var snackBar =
                  SnackBar(content: Text("Đã thêm sản phẩm thành công"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            },
            child: Text("Add to Cart"),
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black, foregroundColor: Colors.white)),
      ),
    );
  }

  Text itemText(String a, String b) {
    return Text.rich(TextSpan(
      text: ("$a: "),
      children: [
        TextSpan(
            text: "$b",
            style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold))
      ],
    ));
  }
}
