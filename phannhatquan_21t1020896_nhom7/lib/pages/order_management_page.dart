import 'package:flutter/material.dart';
import 'package:phannhatquan_21t1020896_nhom7/service/firebase_service.dart';
import 'package:phannhatquan_21t1020896_nhom7/widgets/card_item.dart';

class OrdersScreen extends StatelessWidget {
  final FirebaseService _firebaseService = FirebaseService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Danh sách đơn hàng')),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _firebaseService.getOrders(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Có lỗi xảy ra!'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('Không có đơn hàng.'));
          } else {
            List<Map<String, dynamic>> orders = snapshot.data!;
            return ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return CardItem(order: order, index: index + 1);
              },
            );
          }
        },
      ),
    );
  }
}
