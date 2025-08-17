// import 'package:flutter/material.dart';
// import 'package:gestion_app/frontend/components/product_page/cart_item.dart';

// import 'package:gestion_app/models/cartItem_model.dart';

// class AppRoutes {
//   static Route? onGenerateRoute(RouteSettings settings) {
//     // Autres routes
//     switch (settings.name) {
//       case '/product_add_to_cart':
//         final args = settings.arguments as Map<String, dynamic>;
//         return MaterialPageRoute(
//           builder:
//               (context) => CartPageWithQuantity(
//                 cartItems: args['cartItems'] as List<CartItem>,
//                 userId: args['userId'] as int,
//               ),
//         );
//       default:
//         return MaterialPageRoute(
//           builder:
//               (context) => Scaffold(
//                 body: Center(
//                   child: Text('Route non trouvée: ${settings.name}'),
//                 ),
//               ),
//         );
//     }
//   }
// }
