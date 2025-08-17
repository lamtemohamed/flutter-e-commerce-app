// import 'dart:convert';

// import 'package:gestion_app/backend/api_config/api_config.dart';
// import 'package:gestion_app/models/customer_model.dart';
// import 'package:http/http.dart' as http;

// class ApiCustomerService {
//   static Future<int> postData(CustomerModel clientData) async {
//     try {
//       //envoie de donnée client
//       final response = await http.post(
//         Uri.parse(ApiConfig.customerUrl),
//         headers: {'Content-type': 'application/json'},
//         body: jsonEncode(clientData.toJson()),
//       );
//       if (response.statusCode == 201) {
//         final data = json.decode(response.body);
//         print("Données envoyées avec $data ");
//         return data['id'];
//       } else {
//         print("erreur d'envoi de données ${response.body}");
//         throw Exception(
//           "Erreur lors de l'envoi des données : ${response.body}",
//         );
//       }
//     } catch (e) {
//       throw Exception("erreur interne au serveur $e");
//     }
//   }

//   //recuperations des données clients
//   static Future<List<CustomerModel>> fetchClient() async {
//     final response = await http.get(Uri.parse(ApiConfig.customerUrl));
//     if (response.statusCode == 200) {
//       final List<dynamic> data = json.decode(response.body);
//       return data.map((json) => CustomerModel.fromJson(json)).toList();
//     } else {
//       throw Exception('Echec de charger les données ${response.body}');
//     }
//   }
// }
