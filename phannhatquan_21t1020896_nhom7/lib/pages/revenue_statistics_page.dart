import 'package:flutter/material.dart';
import 'package:phannhatquan_21t1020896_nhom7/service/firebase_service.dart';
import 'package:phannhatquan_21t1020896_nhom7/utils/function.dart';
import 'package:phannhatquan_21t1020896_nhom7/widgets/build_static_row.dart';

class StatisticsScreen extends StatelessWidget {
  final FirebaseService _firebaseService = FirebaseService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Thống kê')),
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _firebaseService.getStatisticsData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Có lỗi xảy ra: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('Không có dữ liệu'));
          }

          Map<String, dynamic> data = snapshot.data!;
          double totalIncome = data['totalIncome']?.toDouble() ?? 0.0;
          double totalExpense = data['totalExpense']?.toDouble() ?? 0.0;
          double profit = data['profit']?.toDouble() ?? 0.0;
          int totalOrders = data['totalOrders'] ?? 0;
          int totalDaysUsedMaterials = data['totalDaysUsedMaterials'] ?? 0;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tổng quan thông tin
                  Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    color: Colors.blue[50],
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tổng quan',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.blueAccent,
                            ),
                          ),
                          SizedBox(height: 16),
                          buildStatisticRow(
                            label: 'Tiền thu vào',
                            value:
                                fomatUtils.formatCurrency(totalIncome.toInt()),
                            icon: Icons.attach_money,
                            color: Colors.green,
                          ),
                          buildStatisticRow(
                            label: 'Tiền ra',
                            value:
                                fomatUtils.formatCurrency(totalExpense.toInt()),
                            icon: Icons.money_off,
                            color: Colors.red,
                          ),
                          buildStatisticRow(
                            label: 'Lợi nhuận',
                            value: fomatUtils.formatCurrency(profit.toInt()),
                            icon: Icons.trending_up,
                            color: profit >= 0 ? Colors.green : Colors.red,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  // Chi tiết thống kê đơn hàng và nguyên liệu
                  buildStatisticRow(
                    label: 'Tổng số đơn hàng',
                    value: '$totalOrders đơn',
                    icon: Icons.shopping_cart,
                    color: Colors.blueAccent,
                  ),
                  buildStatisticRow(
                    label: 'Số ngày chi nguyên liệu',
                    value: '$totalDaysUsedMaterials ngày',
                    icon: Icons.date_range,
                    color: Colors.orange,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
