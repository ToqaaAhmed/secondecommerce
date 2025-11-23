import 'package:flutter/material.dart';
import 'package:secondecommerce/Models/productModel.dart';
import 'package:secondecommerce/Services/productService.dart';

class ProductProvider extends ChangeNotifier{

  ProductModel? productData;
  
  Future getAllProductsProv()async{
    productData= await ProductService.getAllProductsServ();
    notifyListeners();
  }
}