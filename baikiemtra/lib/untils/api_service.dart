import 'package:baikiemtra/entity/email.dart';
import 'package:baikiemtra/entity/myproduct.dart';
import 'package:dio/dio.dart';

class ApiService {
  static Future<List<Myproduct>> getAllProduct() async {
    var dio = Dio();
    var response = await dio.request(
      'https://fakestoreapi.com/products',
      options: Options(
        method: 'GET',
      ),
    );

    if (response.statusCode == 200) {
      List<dynamic> rs = response.data;
      return rs.map((e) => Myproduct.fromJson(e)).toList();
    } else {
      print(response.statusMessage);
      throw Exception(response.statusMessage);
    }
  }

  static Future<List<Email>> getAllEmail() async {
    var dio = Dio();
    var response = await dio.request(
      'https://my.api.mockaroo.com/mock_email?key=36992b60',
      options: Options(
        method: 'GET',
      ),
    );

    if (response.statusCode == 200) {
      List<dynamic> rs = response.data;
      return rs.map((e) => Email.fromJson(e)).toList();
    } else {
      print(response.statusMessage);
      throw Exception(response.statusMessage);
    }
  }
}
