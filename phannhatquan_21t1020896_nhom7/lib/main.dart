import 'package:flutter/material.dart';
import 'package:phannhatquan_21t1020896_nhom7/pages/about_page.dart';
import 'package:phannhatquan_21t1020896_nhom7/pages/material_management_page.dart';
import 'package:phannhatquan_21t1020896_nhom7/pages/order_management_page.dart';
import 'package:phannhatquan_21t1020896_nhom7/pages/revenue_statistics_page.dart';
import 'package:phannhatquan_21t1020896_nhom7/screens/home_screen.dart';
import 'package:phannhatquan_21t1020896_nhom7/screens/login.dart';
import 'package:phannhatquan_21t1020896_nhom7/screens/resgister.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/login',
      routes: {
        '/login': (context) => Login(),
        '/register': (context) => Resgister(),
        '/home': (context) => HomeScreen(),
        '/orders': (context) => OrdersScreen(),
        '/materials': (context) => MaterialsScreen(),
        '/statistics': (context) => StatisticsScreen(),
        '/about': (context) => AboutScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
