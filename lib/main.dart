import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:secondecommerce/Pages/loginPage.dart';
import 'package:secondecommerce/Providers/cartProvider.dart';
import 'package:secondecommerce/Providers/productProvider.dart';
import 'package:secondecommerce/Providers/registProvider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (BuildContext context)=> RegistProvider() ),
        ChangeNotifierProvider(create: (BuildContext context)=> ProductProvider() ),
        ChangeNotifierProvider(create: (BuildContext context)=> CartProvider() ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginPage(),
      ),
      
    );
  }
}
