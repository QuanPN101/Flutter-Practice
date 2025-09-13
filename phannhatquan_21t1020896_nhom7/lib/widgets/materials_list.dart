import 'package:flutter/material.dart';
import 'package:phannhatquan_21t1020896_nhom7/utils/function.dart';

class MaterialsListView extends StatelessWidget {
  final List<Map<String, dynamic>> materialsList;

  const MaterialsListView({Key? key, required this.materialsList})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: materialsList.length,
      itemBuilder: (context, index) {
        final materials = materialsList[index];

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Ngày: ${materials['date']}',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Divider(),
                ...materials.keys
                    .where((key) => key != 'date' && key != 'totalAmount')
                    .map((key) {
                  var material = materials[key];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: ListTile(
                      title: Text(
                        '${material['name']}'
                        ' - '
                        '${material['quantity'].toString()} ${material['unit']}',
                        style: TextStyle(
                            color: const Color.fromARGB(255, 88, 88, 88),
                            fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        'Đơn giá: ${material['price']}',
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold),
                      ),
                      trailing: Text(
                        'Thành tiền: ${fomatUtils.formatCurrency(material['totalPrice'])}',
                        style: TextStyle(
                            fontSize: 12,
                            color: const Color.fromARGB(255, 122, 122, 122),
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                }).toList(),
                Divider(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text(
                      'Tổng cộng',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    trailing: Text(
                      '${fomatUtils.formatCurrency(materials['totalAmount'])}',
                      style: TextStyle(
                          fontSize: 15,
                          color: Colors.red,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
