// ignore: file_names
import 'package:gestion_app/models/product_model.dart';

class CartItem {
  final ProductModel product;
  int quantity; // Pour gérer la quantité du produit dans le panier

  CartItem({required this.product, this.quantity = 1});

  // Méthode pour augmenter la quantité du produit
  void incrementQuantity() {
    quantity++;
  }

  // Méthode pour diminuer la quantité du produit
  void decrementQuantity() {
    if (quantity > 1) {
      quantity--;
    }
  }

  // Calcul du prix total pour cet article dans le panier
  double get totalPrice {
    return product.productPrice * quantity;
  }

  // Méthode pour convertir un CartItem en format JSON adapté à Django
  Map<String, dynamic> toJson(int userId) {
    // La méthode toJson inclut tous les champs attendus par Django
    return {
      'user': userId, // L'ID de l'utilisateur
      'product':
          product.id, // L'ID du produit (assurez-vous que `product.id` existe)
      'quantite': quantity, // La quantité du produit
      'prix_total': totalPrice.toInt(), // Le prix total (converti en entier)
      'status_commande': 'en_attente', // Le statut de la commande (par défaut)
    };
  }
}
