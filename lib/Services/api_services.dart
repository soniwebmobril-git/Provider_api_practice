import 'package:dio/dio.dart';
import 'package:provider_api_practice/Models/product_model.dart';

class ApiServices {
  final Dio dio = Dio();

  Future<List<ProductModel>> getProducts() async {
    final response = await dio.get('https://dummyjson.com/products');

    final List<dynamic> products  = response.data['products'];

    final List<ProductModel> productList= products.map((item) {
      return ProductModel.fromJson(Map<String,dynamic>.from(item));
    }).toList();

    return productList;
  }
}
