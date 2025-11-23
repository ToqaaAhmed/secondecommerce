import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:secondecommerce/Providers/cartProvider.dart';
import 'package:secondecommerce/Providers/registProvider.dart';
import 'package:secondecommerce/customWidgets/cartCard.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = Provider.of<RegistProvider>(context).registData?.userId;

    if(userId== null){
      return Center(child: Text("LOGIN"),);
    }else{
      return Scaffold(
      appBar: AppBar(
        title: Text(
          "You Cart",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.indigoAccent,
          ),
        ),
        centerTitle: true,
      ),
      body: Consumer<CartProvider>(
        builder: (BuildContext context, CartProvider value, Widget? child) {
          final prod=value.cartData?.carts;
          if(prod==null){
            value.getProductsByIdProv(userId: userId);
            return Center(child: RefreshProgressIndicator(),);
          }
          return
          GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
            ),
            itemBuilder: (context, index) {
              return CartCard(prod: prod[index], userId: userId);
            },
          );
        },
      ),

      bottomNavigationBar: Consumer<CartProvider>(
        builder: (context, value, child) {
          return Container(
            color: Colors.indigoAccent,
            width: double.infinity,
            height: 60,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Mazen"),
                Text(
                  "Total Amounttt: ${value.cartData?.totalPrice}",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
    }
  }
}
