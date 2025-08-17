// import 'package:flutter/material.dart';
// import 'package:gestion_app/frontend/components/colors/color.dart';
// import 'package:gestion_app/models/cartItem_model.dart';
// import 'package:gestion_app/models/customer_model.dart';
// import 'package:gestion_app/frontend/components/product_page/cart_item.dart';
// import 'package:gestion_app/backend/services/customer_api.dart';

// class CustomerFormScreen extends StatefulWidget {
//   final List<CartItem> cartItems; // ✅ Ajouté
//   const CustomerFormScreen({super.key, required this.cartItems});

//   @override
//   // ignore: library_private_types_in_public_api
//   _CustomerFormScreenState createState() => _CustomerFormScreenState();
// }

// class _CustomerFormScreenState extends State<CustomerFormScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _clientNameController = TextEditingController();
//   final TextEditingController _clientLastNameController =
//       TextEditingController();
//   final TextEditingController _clientAgeController = TextEditingController();
//   final TextEditingController _clientEmailController = TextEditingController();
//   final TextEditingController _clientTownController = TextEditingController();
//   final TextEditingController _clientNumberController = TextEditingController();

//   bool isLoading = false;

//   void _submitForm() async {
//     if (_formKey.currentState!.validate()) {
//       setState(() => isLoading = true);

//       try {
//         final clientData = CustomerModel(
//           clientName: _clientNameController.text.trim(),
//           clientLastName: _clientLastNameController.text.trim(),
//           clientAge: int.parse(_clientAgeController.text.trim()),
//           clientEmail: _clientEmailController.text.trim(),
//           clientTown: _clientTownController.text.trim(),
//           clientNumber: int.parse(_clientNumberController.text.trim()),
//         );

//         final generatedCustomerId = await ApiCustomerService.postData(
//           clientData,
//         ); // Assure-toi que cette méthode retourne un ID

//         setState(() => isLoading = false);

//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text("Vos données ont été envoyées avec succès"),
//               backgroundColor: AppColors.messengerColor,
//               duration: Duration(seconds: 5),
//               showCloseIcon: true,
//               closeIconColor: AppColors.redColor,
//             ),
//           );
//         }

//         Navigator.pushReplacement(
//           // ignore: use_build_context_synchronously
//           context,
//           MaterialPageRoute(
//             builder:
//                 (context) => CartPageWithQuantity(
//                   cartItems: widget.cartItems,
//                   isValidationMode: true,
//                   customerId: generatedCustomerId,
//                 ),
//           ),
//         );
//       } catch (e) {
//         print("Erreur lors de l'envoi : $e");
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text("Une erreur est survenue, veuillez réessayer."),
//               backgroundColor: AppColors.messengerColor,
//               duration: Duration(seconds: 5),
//               showCloseIcon: true,
//               closeIconColor: AppColors.redColor,
//             ),
//           );
//         }
//       }
//     }
//   }

//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required IconData icon,
//     required String? Function(String?) validator,
//   }) {
//     return TextFormField(
//       controller: controller,
//       decoration: InputDecoration(
//         labelText: label,
//         prefixIcon: Icon(icon),
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//       ),
//       validator: validator,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColors.blackColor,
//         leading: IconButton(
//           onPressed: () => Navigator.pop(context),
//           icon: Icon(Icons.arrow_back, color: AppColors.whiteColor),
//         ),
//       ),
//       backgroundColor: AppColors.formColor,
//       body: Center(
//         child: SingleChildScrollView(
//           padding: EdgeInsets.symmetric(horizontal: 30, vertical: 40),
//           child: Card(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//             elevation: 8,
//             color: AppColors.whiteColor,
//             child: Padding(
//               padding: EdgeInsets.all(25),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   children: [
//                     Text(
//                       "Formulaire client",
//                       style: TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.green[700],
//                       ),
//                     ),
//                     SizedBox(height: 25),
//                     _buildTextField(
//                       controller: _clientNameController,
//                       label: 'Nom',
//                       icon: Icons.person,
//                       validator:
//                           (val) =>
//                               val == null || val.isEmpty
//                                   ? 'Entrez un nom'
//                                   : null,
//                     ),
//                     SizedBox(height: 20),
//                     _buildTextField(
//                       controller: _clientLastNameController,
//                       label: 'Prénom',
//                       icon: Icons.person,
//                       validator:
//                           (val) =>
//                               val == null || val.isEmpty
//                                   ? 'Entrez un prénom'
//                                   : null,
//                     ),
//                     SizedBox(height: 20),
//                     _buildTextField(
//                       controller: _clientAgeController,
//                       label: 'Âge',
//                       icon: Icons.calendar_today,
//                       validator:
//                           (val) =>
//                               val == null || val.isEmpty
//                                   ? 'Entrez un âge'
//                                   : int.tryParse(val) == null ||
//                                       int.parse(val) < 0
//                                   ? 'Âge invalide'
//                                   : null,
//                     ),
//                     SizedBox(height: 20),
//                     _buildTextField(
//                       controller: _clientEmailController,
//                       label: 'Email',
//                       icon: Icons.email,
//                       validator: (val) {
//                         if (val == null || val.isEmpty) {
//                           return 'Entrez un email';
//                         }
//                         final emailRegex = RegExp(
//                           r'^[a-zA-Z]+[\w\.\-]*@[a-zA-Z0-9\-]+\.(com|fr|ci|net|org)$',
//                         );
//                         return !emailRegex.hasMatch(val)
//                             ? 'Email invalide'
//                             : null;
//                       },
//                     ),
//                     SizedBox(height: 20),
//                     _buildTextField(
//                       controller: _clientTownController,
//                       label: 'Ville',
//                       icon: Icons.location_city,
//                       validator:
//                           (val) =>
//                               val == null || val.isEmpty
//                                   ? 'Entrez une ville'
//                                   : null,
//                     ),
//                     SizedBox(height: 20),
//                     _buildTextField(
//                       controller: _clientNumberController,
//                       label: 'Numéro',
//                       icon: Icons.phone,
//                       validator:
//                           (val) =>
//                               val == null || val.length != 10
//                                   ? 'Le numéro doit contenir 10 chiffres'
//                                   : null,
//                     ),
//                     SizedBox(height: 20),
//                     ElevatedButton(
//                       onPressed: isLoading ? null : _submitForm,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: AppColors.greenBackgroundColor[600],
//                         padding: EdgeInsets.symmetric(
//                           horizontal: 40,
//                           vertical: 15,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                       child:
//                           isLoading
//                               ? CircularProgressIndicator(color: Colors.white)
//                               : Text(
//                                 "Valider",
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
