import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:secondecommerce/Models/cartModel.dart';
import 'package:secondecommerce/Providers/cartProvider.dart';

class CartCard extends StatelessWidget {
  final Carts prod;
  final int userId;
  const CartCard({super.key, required this.prod, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(10),
      child: Card(
        margin: EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                border: Border.all(color: Colors.indigoAccent, width: 5),
              ),

              child: Image.network(
                prod.imagePath,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.photo_outlined, color: Colors.indigoAccent),
              ),
            ),
            Column(
              children: [
                Text(prod.name, style: TextStyle(fontWeight: FontWeight.bold)),
                Text("\$ ${prod.price}"),
              ],
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Consumer<CartProvider>(
                builder: (context, value, child) {
                  return IconButton(
                    onPressed: () {
                      value.deleteProductsByIdProv(userId: userId, productId: prod.productId);
                    },
                    icon: Icon(Icons.delete_outline_rounded),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
