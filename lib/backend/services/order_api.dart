import 'dart:convert';
import 'package:gestion_app/backend/api_config/api_config.dart';
import 'package:http/http.dart' as http;
import 'package:gestion_app/models/cartItem_model.dart';

class OrderService {
  static Future<bool> sendOrder(List<CartItem> cartItems, int userId) async {
    final url = Uri.parse(ApiConfig.orderUrl);

    try {
      for (CartItem item in cartItems) {
        final response = await http.post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(item.toJson(userId)),
        );

        if (response.statusCode != 201) {
          print('Échec de l’envoi : ${response.statusCode} - ${response.body}');
          return false;
        } else {
          print("donnée envoyé ${response.body}");
        }
      }

      return true;
    } catch (e) {
      print('Erreur : $e');
      return false;
    }
  }
}
