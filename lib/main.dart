import 'package:flutter/material.dart';
import 'package:gestion_app/frontend/components/product_page/affichage_produit.dart';
import 'package:gestion_app/frontend/components/product_page/cart_item.dart';

void main() {
  runApp(const MyApp(userId: 0));
}

class MyApp extends StatelessWidget {
  final int userId;
  const MyApp({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductsPage(userId: userId),
      routes: {
        '/product_add_to_cart': (context) {
          final args = ModalRoute.of(context)!.settings.arguments as Map;
          return CartPageWithQuantity(
            cartItems: args['cartItems'],
            userId: args['userId'],
          );
        },
      },
    );
  }
}
