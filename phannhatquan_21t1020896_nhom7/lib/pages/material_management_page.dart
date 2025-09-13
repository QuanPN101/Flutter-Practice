import 'package:flutter/material.dart';
import 'package:phannhatquan_21t1020896_nhom7/service/firebase_service.dart';
import 'package:phannhatquan_21t1020896_nhom7/widgets/materials_list.dart';

class MaterialsScreen extends StatelessWidget {
  final FirebaseService _firebaseService = FirebaseService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Center(child: Text('Nguyên liệu'))),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _firebaseService.materialsData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Có lỗi xảy ra'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('Không có dữ liệu'));
          }

          final materialsList = snapshot.data!;

          return MaterialsListView(materialsList: materialsList);
        },
      ),
    );
  }
}
