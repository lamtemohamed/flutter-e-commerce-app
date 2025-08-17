import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gestion_app/backend/services/order_api.dart';
import 'package:gestion_app/frontend/components/colors/color.dart';
import 'package:gestion_app/frontend/components/login_page/register.dart';
import 'package:gestion_app/models/cartItem_model.dart';

class CartPageWithQuantity extends StatefulWidget {
  final List<CartItem> cartItems;
  final int userId;

  const CartPageWithQuantity({
    super.key,
    required this.cartItems,
    required this.userId,
  });

  @override
  // ignore: library_private_types_in_public_api
  _CartPageWithQuantityState createState() => _CartPageWithQuantityState();
}

class _CartPageWithQuantityState extends State<CartPageWithQuantity> {
  void _incrementQuantity(CartItem cartItem) {
    setState(() {
      cartItem.incrementQuantity();
    });
  }

  void _decrementQuantity(CartItem cartItem) {
    setState(() {
      cartItem.decrementQuantity();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.blackColor,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back, color: AppColors.whiteColor),
        ),
      ),
      body:
          widget.cartItems.isEmpty
              ? const Center(child: Text('Votre panier est vide'))
              : ListView.builder(
                itemCount: widget.cartItems.length,
                itemBuilder: (context, index) {
                  final cartItem = widget.cartItems[index];
                  return Card(
                    margin: const EdgeInsets.all(10),
                    child: ListTile(
                      leading: CachedNetworkImage(
                        imageUrl: cartItem.product.productImage,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        placeholder:
                            (context, url) => const Center(
                              child: CircularProgressIndicator(),
                            ),
                        errorWidget:
                            (context, url, error) => const Icon(Icons.error),
                      ),
                      title: Text(cartItem.product.productName),
                      subtitle: Text(
                        '${cartItem.product.productPrice} Fcfa x ${cartItem.quantity}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () {
                              _decrementQuantity(cartItem);
                            },
                          ),
                          Text('${cartItem.quantity}'),
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () {
                              _incrementQuantity(cartItem);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          onPressed: () async {
            // ignore: unnecessary_null_comparison
            if (widget.userId == 0) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const RegisterScreen(cartItems: []),
                ),
              );
              return;
            }

            final success = await OrderService.sendOrder(
              widget.cartItems,
              widget.userId,
            );

            if (success) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Commande envoyée avec succès !')),
              );
              // Tu peux aussi vider le panier ici
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Échec de l’envoi de la commande'),
                ),
              );
            }
          },

          child: const Text('Passer votre commande'),
        ),
      ),
    );
  }
}
