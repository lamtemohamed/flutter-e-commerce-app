// import 'package:flutter/material.dart';
// import 'package:gestion_app/backend/services/adress_api.dart';
// import 'package:gestion_app/backend/services/order_api.dart';
// import 'package:gestion_app/backend/services/order_product_api.dart';
// import 'package:gestion_app/backend/services/user_api.dart';
// import 'package:gestion_app/models/adress_model.dart';
// import 'package:gestion_app/models/cartItem_model.dart';
// import 'package:gestion_app/models/order_model.dart';
// import 'package:gestion_app/models/order_product_model.dart';
// import 'package:gestion_app/models/user_model.dart';

// class CommandPage extends StatefulWidget {
//   final List<CartItem> cartItems;
//   final int userId;

//   const CommandPage({
//     super.key,
//     required this.cartItems,
//     required this.userId,
//   });

//   @override
//   State<CommandPage> createState() => _CommandPageState();
// }

// class _CommandPageState extends State<CommandPage> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController villeController = TextEditingController();
//   final TextEditingController telephoneController = TextEditingController();
//   int? selectedPays;
//   UserRegister? selectedUser;

//   List<UserRegister> users = [];

//   @override
//   void initState() {
//     super.initState();
//     fetchUsers();
//   }

//   Future<void> fetchUsers() async {
//     final fetchedUsers = await UserService().postUser(users as UserRegister);
//     setState(() {
//       users = fetchedUsers as List<UserRegister>;
//       selectedUser = users.firstWhere((u) => u.id == widget.userId, orElse: () => users.first);
//     });
//   }

//   Future<void> _envoyerCommande() async {
//     if (!_formKey.currentState!.validate() || selectedPays == null || selectedUser == null) return;

//     try {
//       // 1. Envoi de l'adresse
//       final adresse = AdresseModel(
//         paysId: selectedPays!,
//         ville: villeController.text,
//         numeroTelephone: telephoneController.text,
//       );
//        int adresseId = await AdressService().postAdresse(adresse);

//       // 2. Calcul total
//       final totalQuantite = widget.cartItems.fold(0, (sum, item) => sum + item.quantity);
     

//       // 3. Envoi de la commande
//       final commande = OrderModel(
//         adresseId: adresseId,
//         userId: selectedUser!.id!,
//         quantite: totalQuantite,
       
//       );
//       int commandeId = await OrderApiService().postCommande(commande);

//       // 4. Envoi des produits de la commande
//       for (final cartItem in widget.cartItems) {
//         final cmdProduct = OrderProductModel(
//           commandId: commandeId,
//           productId: cartItem.product.id!,
//           quantite: cartItem.quantity,
//           prixTotal: cartItem.totalPrice,
//         );
//         await OrderProductApiService().postData(cmdProduct);
//       }

//       // 5. Affichage succès
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Commande envoyée avec succès !')),
//       );

//       Navigator.pop(context); // Retour au panier ou autre page

//     } catch (e) {
//       print("Erreur lors de l'envoi : $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Erreur lors de l\'envoi')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Valider la commande")),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: users.isEmpty
//             ? const Center(child: CircularProgressIndicator())
//             : Form(
//                 key: _formKey,
//                 child: ListView(
//                   children: [
//                     DropdownButtonFormField<String>(
//                       value: selectedPays,
//                       items: ['Côte d’Ivoire', 'Mali', 'Sénégal', 'France']
//                           .map((pays) => DropdownMenuItem(value: pays, child: Text(pays)))
//                           .toList(),
//                       onChanged: (value) => setState(() => selectedPays = value),
//                       decoration: const InputDecoration(labelText: 'Pays'),
//                       validator: (value) => value == null ? 'Choisissez un pays' : null,
//                     ),
//                     TextFormField(
//                       controller: villeController,
//                       decoration: const InputDecoration(labelText: 'Ville'),
//                       validator: (value) => value == null || value.isEmpty ? 'Entrez une ville' : null,
//                     ),
//                     TextFormField(
//                       controller: telephoneController,
//                       keyboardType: TextInputType.phone,
//                       decoration: const InputDecoration(labelText: 'Téléphone'),
//                       validator: (value) => value == null || value.isEmpty ? 'Entrez un téléphone' : null,
//                     ),
//                     DropdownButtonFormField<UserRegister>(
//                       value: selectedUser,
//                       items: users.map((user) {
//                         return DropdownMenuItem(
//                           value: user,
//                           child: Text('${user.nom} (${user.email})'),
//                         );
//                       }).toList(),
//                       onChanged: (value) => setState(() => selectedUser = value),
//                       decoration: const InputDecoration(labelText: 'Utilisateur'),
//                     ),
//                     const SizedBox(height: 20),
//                     ElevatedButton(
//                       onPressed: _envoyerCommande,
//                       child: const Text("Envoyer la commande"),
//                     ),
//                   ],
//                 ),
//               ),
//       ),
//     );
//   }
// }
