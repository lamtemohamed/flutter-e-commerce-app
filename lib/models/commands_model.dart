class OrderModel {
  int? id;
  int? userId;
  int? adresseId;
  String statusCommande;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<OrderProductModel> products;

  OrderModel({
    this.id,
    this.userId,
    this.adresseId,
    this.statusCommande = 'en_attente',
    this.createdAt,
    this.updatedAt,
    required this.products,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      userId: json['user'],
      adresseId: json['adresse'],
      statusCommande: json['status_commande'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      products:
          (json['order_products'] as List)
              .map((item) => OrderProductModel.fromJson(item))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "user": userId,
      "adresse": adresseId,
      "status_commande": statusCommande,
      "order_products": products.map((item) => item.toJson()).toList(),
    };
  }
}

//commande_produit model
class OrderProductModel {
  final int? id;
  final int commandId;
  final int productId;
  final int quantity;
  final double prixTotal;

  OrderProductModel({
    this.id,
    required this.commandId,
    required this.productId,
    required this.quantity,
    required this.prixTotal,
  });

  factory OrderProductModel.fromJson(Map<String, dynamic> json) {
    return OrderProductModel(
      id: json['id'],
      commandId: json['foreign_key_commande'],
      productId: json['foreign_key_product'],
      quantity: json['quantity'],
      prixTotal: double.parse(json['prix_total'].toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'foreign_key_commande': commandId,
      'foreign_key_product': productId,
      'quantity': quantity,
      'prix_total': prixTotal,
    };
  }
}
