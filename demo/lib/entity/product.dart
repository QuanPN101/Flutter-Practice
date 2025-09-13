import 'package:flutter/material.dart';

class Product {
  late String name;
  late String unit;
  late String price;
  late Color avtColor;
  Product(this.name, this.unit, this.price,
      {this.avtColor = Colors
          .grey}); //{thuộc tính tùy hc ọn k đưa vào cũng đc . nếu k đưa vào sẽ lấy màu xám làm mặc định}
}

// Danh sách sản phẩm
var listProduct = [
  Product("KIWI", "PC", "50", avtColor: Colors.blueAccent),
  Product("Xoài", "Kg", "40", avtColor: Colors.yellow),
  Product("Cam", "kg", "40", avtColor: Colors.orange),
  Product("Bơ", "kg", "40", avtColor: const Color.fromARGB(255, 51, 10, 104)),
  Product("Dưa hấu", "kg", "40", avtColor: Colors.blueAccent),
  Product("Thanh long", "kg", "40", avtColor: Colors.blueAccent),
];
