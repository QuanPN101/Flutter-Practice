import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class FirebaseService {
  //hàm đăng nhập
  void loginUser(BuildContext context, String email, String password) async {
    try {
      final auth = FirebaseAuth.instance;
      await auth.signInWithEmailAndPassword(email: email, password: password);
      Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Tài khoản hoặc mật khẩu không chính xác!')),
      );
    }
  }

  //hàm đăng xuất
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> logout(BuildContext context) async {
    try {
      await _auth.signOut();
      Navigator.pushReplacementNamed(context, '/login');
    } catch (e) {
      print("Lỗi");
    }
  }

  //hàm đăng ký
  void registerUser(BuildContext context, String email, String password) async {
    try {
      final auth = FirebaseAuth.instance;
      await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Đăng ký thành công!')),
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Đăng ký thất bại: ${e.toString()}')),
      );
    }
  }

  // Hàm lấy doanh thu và chi phí
  Future<Map<String, dynamic>> getStatisticsData() async {
    double totalIncome = 0.0; // Tiền thu
    double totalExpense = 0.0; // Tiền ra
    int totalOrders = 0; // Tổng số đơn hàng
    int totalDaysUsedMaterials = 0; // Tổng số ngày sử dụng nguyên liệu

    try {
      // Lấy tổng tiền từ bảng orders
      var ordersSnapshot =
          await FirebaseFirestore.instance.collection('orders').get();
      totalOrders = ordersSnapshot.docs.length; // Số đơn hàng

      for (var orderDoc in ordersSnapshot.docs) {
        totalIncome += orderDoc['totalmoney']?.toDouble() ?? 0.0;
      }

      // Lấy tổng chi phí từ bảng daily_materials
      var materialsSnapshot =
          await FirebaseFirestore.instance.collection('daily_materials').get();
      totalDaysUsedMaterials =
          materialsSnapshot.docs.length; // Số ngày chi nguyên vật liệu

      for (var doc in materialsSnapshot.docs) {
        var materialsCollection =
            await doc.reference.collection('materials').get();
        for (var materialDoc in materialsCollection.docs) {
          double quantity = materialDoc['Số lượng']?.toDouble() ?? 0.0;
          double price = materialDoc['Giá']?.toDouble() ?? 0.0;
          totalExpense += quantity * price;
        }
      }
    } catch (e) {
      print("Lỗi khi lấy dữ liệu: $e");
      return {};
    }

    double profit = totalIncome - totalExpense;

    return {
      'totalIncome': totalIncome,
      'totalExpense': totalExpense,
      'profit': profit,
      'totalOrders': totalOrders,
      'totalDaysUsedMaterials': totalDaysUsedMaterials,
    };
  }

  //hàm lấy danh sách các ngày sử dụng nguyên liệu
  final Future<List<Map<String, dynamic>>> materialsData = fetchMaterials();

  static Future<List<Map<String, dynamic>>> fetchMaterials() async {
    final snapshot =
        await FirebaseFirestore.instance.collection('daily_materials').get();

    List<Map<String, dynamic>> materialsList = [];

    for (var doc in snapshot.docs) {
      Map<String, dynamic> materials = {};
      double totalAmount = 0.0;

      materials['date'] = doc.id;

      final materialsSnapshot =
          await doc.reference.collection('materials').get();
      for (var materialDoc in materialsSnapshot.docs) {
        var data = materialDoc.data() as Map<String, dynamic>;
        double quantity = data['Số lượng'] ?? 0.0;
        double price = data['Giá'] ?? 0.0;
        double totalPrice = quantity * price;
        materials[materialDoc.id] = {
          'name': materialDoc.id,
          'quantity': quantity,
          'price': price,
          'unit': data['Đơn vị'],
          'totalPrice': totalPrice,
        };
        totalAmount += totalPrice;
      }

      materials['totalAmount'] = totalAmount;

      materialsList.add(materials);
    }

    return materialsList;
  }

  // Hàm lấy danh sách đơn hàng từ Firestore
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Map<String, dynamic>>> getOrders() async {
    QuerySnapshot snapshot = await _firestore.collection('orders').get();
    return snapshot.docs
        .map((doc) => doc.data() as Map<String, dynamic>)
        .toList();
  }
}
