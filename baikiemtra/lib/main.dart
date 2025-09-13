import 'package:baikiemtra/login.dart';
import 'package:baikiemtra/shoppe.dart';
import 'package:flutter/material.dart';
import 'my_gmail.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/gmail': (context) => MyGmail(),
        '/shoppe': (context) => MyShoppe(),
        '/login': (context) => MyLogin(),
      },
      debugShowCheckedModeBanner: false,
      initialRoute: "/gmail",
    );
  }
}
