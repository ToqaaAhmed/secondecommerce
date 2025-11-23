import 'package:flutter/material.dart';
import 'package:secondecommerce/Models/cartModel.dart';
import 'package:secondecommerce/Services/cartService.dart';

class CartProvider extends ChangeNotifier{

  CartModel? cartData;
  String? message;

  Future getProductsByIdProv({required int userId})async{
    cartData= await CartService.getProductsByIdServ(userId: userId);
    notifyListeners();
  }

  Future deleteProductsByIdProv({required int userId,required int productId})async{
    message=await CartService.deleteProductsByIdServ(userId: userId, productId: productId);
    getProductsByIdProv(userId: userId);
    notifyListeners();
  }

   Future addProductsByIdProv({required int userId,required int productId})async{
    message=await CartService.addProductsByIdServ(userId: userId, productId: productId);
    getProductsByIdProv(userId: userId);
    notifyListeners();
  }
}