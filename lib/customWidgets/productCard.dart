import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:secondecommerce/Models/productModel.dart';
import 'package:secondecommerce/Providers/cartProvider.dart';

class ProductCard extends StatelessWidget {
  final Products prod;
  final int userId;
  const ProductCard({super.key, required this.prod, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(10),
      child: Card(
        child: Column(
          children: [
            Image.network(
              prod.imagePath,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.photo_outlined),
            ),
            Text(prod.name, style: TextStyle(fontWeight: FontWeight.bold)),
            Text("\$ ${prod.price}"),
            Consumer<CartProvider>(
              builder: (context, value, child) {
                dynamic cartproduct = value.cartData?.carts;
                bool isInCart = cartproduct?.any(
                  (elem) => elem.productId == prod.productId,
                )?? false;
                return ElevatedButton(
                  onPressed: () {
                    if (isInCart) {
                      value.deleteProductsByIdProv(
                        userId: userId,
                        productId: prod.productId,
                      );
                    } else {
                      value.addProductsByIdProv(
                        userId: userId,
                        productId: prod.productId,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isInCart   ? Colors.greenAccent : Colors.indigoAccent,
                  ),
                  child: Text(isInCart ? "Added ✓" : "Add to Cart",style: TextStyle(color: Colors.white),),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
