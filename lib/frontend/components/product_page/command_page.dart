import 'package:flutter/material.dart';
import 'package:gestion_app/backend/services/apiService/api.dart';
import 'package:gestion_app/frontend/components/product_page/order_succes_page.dart';
import 'package:gestion_app/models/cartItem_model.dart';

class OrderConfirmationPage extends StatefulWidget {
  final List<CartItem> cartItems;
  final int userId;
  final Map<String, dynamic> adresse;

  const OrderConfirmationPage({
    super.key,
    required this.cartItems,
    required this.userId,
    required this.adresse,
  });

  @override
  // ignore: library_private_types_in_public_api
  _OrderConfirmationPageState createState() => _OrderConfirmationPageState();
}

class _OrderConfirmationPageState extends State<OrderConfirmationPage> {
  bool _isLoading = false;

  Future<void> _submitOrder() async {
    setState(() => _isLoading = true);

    try {
      // 1. Créer l'adresse d'abord
      final adresseId = await ApiService().createAdresse(widget.adresse);

      // 2. Créer la commande
      final order = {
        'user': widget.userId,
        'adresse': adresseId,
        'status_commande': 'en_attente',
        'order_products':
            widget.cartItems
                .map(
                  (item) => {
                    'foreign_key_product': item.product.id,
                    'quantity': item.quantity,
                    'prix_total': item.totalPrice,
                  },
                )
                .toList(),
      };

      final orderId = await ApiService().createOrder(order);

      // 3. Rediriger vers la page de succès
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => OrderSuccessPage(orderId: orderId),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Erreur: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.cartItems.fold(
      0.0,
      (sum, item) => sum + item.totalPrice,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Confirmation de commande')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Récapitulatif de la commande:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...widget.cartItems.map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Text(
                  '${item.product.productName} x ${item.quantity} - ${item.totalPrice} Fcfa',
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Total: $total Fcfa',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            const Text(
              'Adresse de livraison:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text('Pays: ${widget.adresse['pays']}'),
            Text('Ville: ${widget.adresse['ville']}'),
            Text('Téléphone: ${widget.adresse['numero_telephone']}'),
            const Spacer(),
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : ElevatedButton(
                  onPressed: _submitOrder,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  child: const Text('Confirmer la commande'),
                ),
          ],
        ),
      ),
    );
  }
}
