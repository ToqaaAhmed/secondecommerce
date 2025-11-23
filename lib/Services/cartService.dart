import 'package:dio/dio.dart';
import 'package:secondecommerce/Models/cartModel.dart';

class CartService{
  static Dio dio=Dio();
  static Future getProductsByIdServ({required int userId})async{
    try{
      Response res= await dio.get("https://ecommerceflutter2.runasp.net/api/Cart/$userId");
      return CartModel.fromJson(res.data);

      }on DioException catch(e){
        throw Exception(e);
      }
  }

  static Future deleteProductsByIdServ({required int userId,required productId})async{
    try{
      Response res= await dio.delete("https://ecommerceflutter2.runasp.net/api/Cart/$userId/remove-product",
      data: {"productId": productId }
      );
      return res.data["message"];

      }on DioException catch(e){
        throw Exception(e);
      }
  }

   static Future addProductsByIdServ({required int userId,required productId})async{
    try{
      Response res= await dio.post("https://ecommerceflutter2.runasp.net/api/Cart/$userId/add-product",
      data: {"productId": productId }
      );
      return res.data["message"];

      }on DioException catch(e){
        throw Exception(e);
      }
  }
}