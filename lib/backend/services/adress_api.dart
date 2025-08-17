// import 'dart:convert';

// import 'package:gestion_app/backend/api_config/api_config.dart';
// import 'package:gestion_app/models/adress_model.dart';
// import 'package:http/http.dart' as http;

// class AdressService {
//   Future<AdresseModel> postAdresse(AdresseModel adresse) async {
//     try {
//       final response = await http.post(
//         Uri.parse(ApiConfig.adressUrl),
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode(adresse.toJson()),
//       );

//       if (response.statusCode == 201) {
//         final data = jsonDecode(response.body);
//         print("Données envoyées avec succès $data");
//         return AdresseModel.fromJson(data); // 👈 retourne un vrai objet
//       } else {
//         print("Erreur d'envoi de donnée : ${response.body}");
//         throw Exception("Erreur d'envoi de l'adresse");
//       }
//     } catch (e, stackTrace) {
//       print("Erreur interne au serveur : $e");
//       print("Stack trace: $stackTrace");
//       throw Exception('Erreur interne au serveur : $e');
//     }
//   }

//   //recuperation des données adress
//   // Future<List<AdresseModel>> getAdress() async {
//   //   final response = await http.get(Uri.parse(ApiConfig.adressUrl));
//   //   if (response.statusCode == 200) {
//   //     final List<dynamic> data = json.decode(response.body);
//   //     print("donnee recupere avec success $data");
//   //     return data.map((json) => AdresseModel.fromJson(json)).toList();
//   //   } else {
//   //     throw Exception("Erreur lors du chargement des adresses");
//   //   }
//   // }
// }
