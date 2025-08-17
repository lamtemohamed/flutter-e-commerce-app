// class CustomerModel {
//   int? id;
//   final String clientName;
//   final String clientLastName;
//   final int clientAge;
//   final String clientEmail;
//   final String clientTown;
//   final int clientNumber;
//   final int nombreAchat;
//   final bool statusClient;

//   CustomerModel({
//     this.id,
//     required this.clientName,
//     required this.clientLastName,
//     required this.clientAge,
//     required this.clientEmail,
//     required this.clientTown,
//     required this.clientNumber,
//     this.nombreAchat = 0,
//     this.statusClient = false,
//   });

//   factory CustomerModel.fromJson(Map<String, dynamic> json) {
//     return CustomerModel(
//       id: json['id'],
//       clientName: json['nom_du_client'],
//       clientLastName: json['prenom_du_client'],
//       clientAge: json['age_client'],
//       clientEmail: json['email'],
//       clientTown: json['ville_client'],
//       clientNumber: json['numero_client'],
//       nombreAchat: json['nombre_achat'],
//       statusClient: json['status_client'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'nom_du_client': clientName,
//       'prenom_du_client': clientLastName,
//       'age_client': clientAge,
//       'email': clientEmail,
//       'ville_client': clientTown,
//       'numero_client': clientNumber,
//       'nombre_achat': nombreAchat,
//       'status_client': statusClient,
//     };
//   }
// }
