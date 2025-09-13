import 'package:flutter/material.dart';
import 'package:test02/page/order_page.dart';

void main() async {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/orders',
      routes: {
        '/orders': (context) => OrdersPage(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
