import 'package:dio/dio.dart';
import 'package:secondecommerce/Models/productModel.dart';

class ProductService{
  static Dio dio=Dio();

  static Future getAllProductsServ()async{
    try{
      Response res= await dio.get("https://ecommerceflutter2.runasp.net/api/Product/all");
      return ProductModel.fromJson(res.data);
    }on DioException catch(e){
      throw Exception(e);
    }
  }
}