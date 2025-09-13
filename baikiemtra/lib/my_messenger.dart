import 'package:baikiemtra/entity/myproduct.dart';
import 'package:baikiemtra/untils/api_service.dart';
import 'package:flutter/material.dart';

class MyMessenger extends StatefulWidget {
  @override
  State<MyMessenger> createState() => _MyMessengerState();
}

class _MyMessengerState extends State<MyMessenger> {
  late Future<List<Myproduct>> lsMyProduct;

  @override
  void initState() {
    super.initState();
    lsMyProduct = ApiService.getAllProduct();
  }

  @override
  Widget build(BuildContext ctxt) {
    return Scaffold(
      body: FutureBuilder<List<Myproduct>>(
        future: lsMyProduct,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else {
            var data = snapshot.data!;
            return myListView(data);
          }
        },
      ),
    );
  }

  Widget myListView(List<Myproduct> ls) {
    return ListView(
      children: ls.map((e) => myItem(e)).toList(),
    );
  }

  Widget myItem(Myproduct p) {
    return Card(
      elevation: 8,
      margin: EdgeInsets.all(10.0),
      child: Padding(
        padding: EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              p.image,
              height: 150.0,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 10.0),
            Text(
              p.title,
              style: TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5.0),
            Text(
              '\$${p.price.toString()}',
              style: TextStyle(
                  fontSize: 14.0,
                  color: const Color.fromARGB(255, 16, 115, 237),
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5.0),
            Text(
              p.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.0,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.star_border_outlined,
                        color: const Color.fromARGB(255, 255, 126, 126),
                        size: 16.0),
                    SizedBox(width: 5.0),
                    Text(
                      '${p.rating.rate}',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey),
                    ),
                  ],
                ),
                Text(
                  '${p.rating.count} đánh giá',
                  style: TextStyle(fontSize: 12.0, color: Colors.grey[600]),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
