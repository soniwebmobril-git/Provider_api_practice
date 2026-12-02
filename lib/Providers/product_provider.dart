import 'package:flutter/cupertino.dart';
import 'package:provider_api_practice/Models/product_model.dart';
import 'package:provider_api_practice/Services/api_services.dart';

class ProductProvider extends ChangeNotifier {
  final ApiServices apiServices = ApiServices();

  List<ProductModel> products = [];

  bool isLoading = false;

  void clearProducts() {
    products = [];
    notifyListeners();
  }

  //Ab clearProducts() method ko hum API call karne ke liye use nahi karenge Iske badle ek naya function banayenge



  Future<void> fetchProducts() async {
    isLoading = true;
    notifyListeners();

    products = await apiServices.getProducts();
    isLoading = false;
    notifyListeners();
  }
}
