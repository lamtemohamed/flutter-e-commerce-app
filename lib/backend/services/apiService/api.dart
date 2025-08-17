import 'dart:convert';

import 'package:gestion_app/backend/api_config/api_config.dart';
import 'package:gestion_app/models/pays_model.dart';
import 'package:gestion_app/models/user_model.dart';
import 'package:http/http.dart' as http;

class ApiServiceAll {
  static Future<List<PaysModel>> fetchPays() async {
    final response = await http.get(Uri.parse(ApiConfig.paysUrl));
    if (response.statusCode == 200) {
      return (json.decode(response.body) as List)
          .map((item) => PaysModel.fromJson(item))
          .toList();
    } else {
      throw Exception('Failed to load pays');
    }
  }

  static Future<List<UserModel>> fetchAllUsers() async {
    final response = await http.get(Uri.parse(ApiConfig.registerUrl));
    if (response.statusCode == 200) {
      return (json.decode(response.body) as List)
          .map((item) => UserModel.fromJson(item))
          .toList();
    } else {
      throw Exception('Failed to load users');
    }
  }

  Future<int> createAdresse(Map<String, dynamic> adresse) async {
    final response = await http.post(
      Uri.parse(ApiConfig.adressUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(adresse),
    );
    if (response.statusCode == 201) {
      print("donnée adress envoyé avec success ${response.body}");
      return json.decode(response.body)['id'];
    } else {
      print("erreur d'envoie ${response.body}");
      throw Exception('Failed to create adresse');
    }
  }

  Future<int> createOrder(Map<String, dynamic> order) async {
    final response = await http.post(
      Uri.parse(ApiConfig.orderUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(order),
    );
    if (response.statusCode == 201) {
      print("donne envoyé avec succes ${response.body}");
      return json.decode(response.body)['id'];
    } else {
      print("echec d'envoie ${response.body}");
      throw Exception('Failed to create order');
    }
  }
}
