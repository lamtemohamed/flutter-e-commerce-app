// import 'dart:convert';

// import 'package:gestion_app/backend/api_config/api_config.dart';
// import 'package:gestion_app/models/pays_model.dart';
// import 'package:http/http.dart' as http;

// class PaysService {
//   Future<List<PaysModel>> getPays() async {
//     final response = await http.get(Uri.parse(ApiConfig.paysUrl));
//     if (response.statusCode == 200) {
//       final List<dynamic> data = jsonDecode(response.body);
//       print("donnée recupere avec succes $data");
//       return data.map((e) => PaysModel.fromJson(e)).toList();
//     } else {
//       throw Exception("erreur lors de l'envoie ${response.body}");
//     }
//   }
// }
