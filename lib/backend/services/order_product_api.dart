// import 'dart:convert';

// import 'package:gestion_app/backend/api_config/api_config.dart';
// import 'package:gestion_app/models/commands_model.dart';
// import 'package:http/http.dart' as http;

// class OrderProductApiService {
//   Future<void> postData(OrderProductModel data) async {
//     try {
//       final response = await http.post(
//         Uri.parse(ApiConfig.orderProductUrl),
//         headers: {'Content-type': 'application/json'},
//         body: jsonEncode(data.toJson()),
//       );
//       if (response.statusCode == 201) {
//         print('commande ajouté ${response.body}');
//       } else {
//         print("erreur d'ajout ${response.body}");
//       }
//     } catch (error) {
//       throw Exception('erreur interne au serveur $error');
//     }
//   }
// }
