import 'package:dio/dio.dart';

import '../model/product_model.dart';
import '../model/products_model.dart';

class ApiService {
  static final Dio _dio = Dio();

  static Future<List<Products>> getProducts() async {
    try {
      final response = await _dio.get('https://dummyjson.com/products');

      print('✅ Status Code: ${response.statusCode}');
      print('✅ Response Body: ${response.data}');

      final productsModel = ProductsModel.fromJson(response.data);

      print('✅ First Product Title: ${productsModel.products?.first.title}');

      return productsModel.products ?? [];
    } catch (e) {
      print('❌ API Error: $e');
      rethrow;
    }
  }
}