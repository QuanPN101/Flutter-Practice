import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:phannhatquan_21t1020896/pages/about_page.dart';
import 'package:phannhatquan_21t1020896/pages/material_management_page.dart';
import 'package:phannhatquan_21t1020896/pages/order_management_page.dart';
import 'package:phannhatquan_21t1020896/pages/revenue_statistics_page.dart';
import 'package:phannhatquan_21t1020896/screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // Khởi tạo Firebase
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ứng Dụng Flutter',
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginScreen(),
        '/register': (context) => RegisterScreen(),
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
