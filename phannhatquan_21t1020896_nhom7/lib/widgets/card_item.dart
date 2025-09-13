import 'package:flutter/material.dart';
import 'package:phannhatquan_21t1020896_nhom7/screens/order_details_screen.dart';
import 'package:phannhatquan_21t1020896_nhom7/utils/function.dart';

class CardItem extends StatelessWidget {
  final Map<String, dynamic> order;
  final int index; // Thêm tham số index

  const CardItem({Key? key, required this.order, required this.index})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 4.0, // Hiệu ứng đổ bóng nhẹ
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0), // Bo tròn góc Card
      ),
      margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0), // Căn lề
      child: Padding(
        padding: EdgeInsets.all(8.0), // Khoảng cách bên trong Card
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Cột 1: Thứ tự
            Container(
              margin: EdgeInsets.all(5),
              width: 40.0,
              height: 40.0, // Đảm bảo chiều cao và chiều rộng của vòng tròn
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color.fromARGB(
                    255, 133, 200, 255), // Màu nền vòng tròn
                shape: BoxShape.circle, // Hình dạng vòng tròn
              ),
              child: Text(
                '$index', // Hiển thị số thứ tự
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            // Cột 2: Tên và Số điện thoại
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order['name'] ?? 'Không có tên',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 97, 97, 97),
                    ),
                  ),
                  Text(
                    order['phone'] ?? 'Không có số điện thoại',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      color: const Color.fromARGB(255, 126, 126, 126),
                    ),
                  ),
                ],
              ),
            ),
            // Cột 3: Số lượng
            Container(
              width: 70.0,
              alignment: Alignment.center,
              child: Text(
                'SL: ${order['quantity']}',
                style: TextStyle(
                  fontSize: 12,
                  color: const Color.fromARGB(255, 97, 97, 97),
                ),
              ),
            ),
            // Cột 4: Tổng tiền
            Container(
              width: 100.0,
              alignment: Alignment.center,
              child: Text(
                '${fomatUtils.formatCurrency(order['totalmoney'])}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 97, 97, 97),
                ),
              ),
            ),
            // Cột 5: IconButton (Chi tiết)
            Container(
              width: 40.0,
              alignment: Alignment.center,
              child: IconButton(
                icon: Icon(
                  Icons.remove_red_eye_outlined,
                  color: const Color.fromARGB(255, 150, 222, 255),
                  size: 20.0,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => OrderDetailScreen(order: order),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
