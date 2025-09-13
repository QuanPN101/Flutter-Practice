import 'package:flutter/material.dart';
import 'package:flutter_application_1/my_gmail.dart';
import 'package:flutter_application_1/my_place.dart';
import 'package:flutter_application_1/my_productList.dart';
import 'package:flutter_application_1/my_shop.dart';
import 'package:flutter_application_1/my_shoppingcart.dart';
import 'package:flutter_application_1/test.dart';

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
        '/place': (context) => MyPlace(),
        '/test': (context) => MyTest()
      },
      debugShowCheckedModeBanner: false,
      initialRoute: "/test",
    );
  }
}
