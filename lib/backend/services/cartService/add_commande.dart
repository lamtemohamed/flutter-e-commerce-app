//cette class sert a ajouter chaque produit a sa commande

import 'package:gestion_app/backend/services/order_api.dart';
import 'package:gestion_app/backend/services/order_product_api.dart';
import 'package:gestion_app/models/commands_model.dart';
import 'package:gestion_app/models/product_model.dart';

class CartService {
  Future<void> addToOrder(OrderModel order, ProductModel product) async {
    try {
      // Créer un modèle OrderProductModel pour lier le produit à la commande
      final orderProduct = OrderProductModel(
        id: null,
        commandId: order.id!, // L'ID du client (lié à la commande)
        productId: product.id!, // L'ID du produit à ajouter
        quantity: 1, // Quantité par défaut
        prixTotal:
            product
                .productPrice, // Prix total pour la quantité de produit ajoutée
      );

      // Envoie des données du produit au backend via l'API pour ajouter la relation
      await OrderProductApiService().postData(orderProduct);
      print('Produit ajouté avec succès à la commande');

      // Mise à jour de la commande (si nécessaire)
      await OrderApiService().updateOrder(order);
      print('Commande mise à jour');
    } catch (e) {
      print("Erreur lors de l'ajout du produit à la commande: $e");
    }
  }
}
