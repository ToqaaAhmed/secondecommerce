import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:secondecommerce/Pages/cartPage.dart';
import 'package:secondecommerce/Providers/productProvider.dart';
import 'package:secondecommerce/Providers/registProvider.dart';
import 'package:secondecommerce/customWidgets/productCard.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final userId=Provider.of<RegistProvider>(context,).registData?.userId;
    if(userId==null){
      return Text("LOGIN");
    }else{
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: (){
            Navigator.push(context,
            MaterialPageRoute(builder: (context)=> CartPage()));
          }, icon: Icon(Icons.shopping_cart_outlined,size: 40,color: Colors.indigoAccent,))
        ],
        title: Text(
          "Products",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.indigoAccent,
          ),
        ),
        centerTitle: true,
      ),
      body: Consumer<ProductProvider>(
        builder: (context, value, child) {
          final prods=value.productData?.products;
          if(prods==null){
            value.getAllProductsProv();
            return Center(child: RefreshProgressIndicator(),);
          }else{
      
        return Padding(padding: EdgeInsetsGeometry.all(10),
        child:
        GridView.builder(
          itemCount: prods.length ,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
         itemBuilder: (context,index){
          return ProductCard(prod: prods[index], userId: userId);
         })
        );
          }
          } ,
      ),
    );
    }
  }
}
