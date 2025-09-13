import 'package:flutter/material.dart';
import 'package:phannhatquan_21t1020896_nhom7/utils/function.dart';

class OrderDetailScreen extends StatelessWidget {
  final Map<String, dynamic> order;

  const OrderDetailScreen({Key? key, required this.order}) : super(key: key);

  Widget _buildInfoRow(String title, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: const Color.fromARGB(255, 137, 137, 137)),
        SizedBox(width: 8.0),
        Text(
          title,
          style: TextStyle(
              fontSize: 16, color: const Color.fromARGB(255, 137, 137, 137)),
        ),
        SizedBox(width: 8.0),
        Expanded(
          child: Text(
            value.isNotEmpty ? value : 'Không có thông tin',
            style: TextStyle(
                fontSize: 16,
                color: const Color.fromARGB(255, 59, 59, 59),
                fontWeight: FontWeight.bold),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Chi Tiết Đơn Hàng'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Thông tin khách hàng
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.withOpacity(0.4)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow(
                      'Tên khách hàng', order['name'] ?? '', Icons.person),
                  SizedBox(height: 4.0),
                  _buildInfoRow(
                      'Số điện thoại', order['phone'] ?? '', Icons.phone),
                  SizedBox(height: 4.0),
                  _buildInfoRow(
                      'Địa chỉ', order['address'] ?? '', Icons.location_on),
                ],
              ),
            ),
            SizedBox(height: 16.0),

            // Thông tin đơn hàng
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.withOpacity(0.4)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow('Tên đơn vị giao hàng',
                      order['shippingCompany'] ?? '', Icons.local_shipping),
                  SizedBox(height: 4.0),
                  _buildInfoRow('Số điện thoại giao hàng',
                      order['shippingPhone'] ?? '', Icons.phone),
                ],
              ),
            ),
            SizedBox(height: 16.0),

            // Thông tin thanh toán
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.withOpacity(0.4)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow('Phương thức thanh toán',
                      order['paymentMethod'] ?? '', Icons.payment),
                  SizedBox(height: 4.0),
                  _buildInfoRow('Số lượng', order['quantity'].toString(),
                      Icons.production_quantity_limits),
                  SizedBox(height: 4.0),
                  _buildInfoRow(
                      'Tổng tiền',
                      '${fomatUtils.formatCurrency(order['totalmoney'])}',
                      Icons.monetization_on),
                  SizedBox(height: 4.0),
                  _buildInfoRow(
                      'Ngày đặt hàng',
                      order['strardate'] != null
                          ? fomatUtils.formatTimestampToDate(order['strardate'])
                          : 'Chưa xác định',
                      Icons.calendar_today),
                  SizedBox(height: 4.0),
                  _buildInfoRow(
                      'Ngày giao hàng',
                      order['enddate'] != null
                          ? fomatUtils.formatTimestampToDate(order['enddate'])
                          : 'Chưa xác định',
                      Icons.calendar_today),
                ],
              ),
            ),
            SizedBox(height: 16.0),

            // Ghi chú
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.withOpacity(0.4)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow('Ghi chú', order['notes'] ?? '', Icons.note),
                ],
              ),
            ),
            SizedBox(height: 32.0),
          ],
        ),
      ),
    );
  }
}
