import 'package:demo/my_gmail.dart';
import 'package:demo/my_productList.dart';
import 'package:demo/my_shop.dart';
import 'package:demo/my_shoppingcart.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/product_list': (context) => MyProductList(),
        '/shopping_cart': (context) => MyShoppingCart(),
        '/gmail': (context) => MyGmail(),
        '/shop': (context) => MyShop(),
      },
      debugShowCheckedModeBanner: false,
      initialRoute: "/gmail",
    );
  }
}
