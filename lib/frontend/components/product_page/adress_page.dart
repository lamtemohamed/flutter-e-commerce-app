import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:gestion_app/backend/api_config/api_config.dart';
import 'package:gestion_app/backend/services/apiService/api.dart';
import 'package:gestion_app/models/cartItem_model.dart';
import 'package:gestion_app/models/login.dart';
import 'package:gestion_app/models/pays_model.dart';
import 'package:gestion_app/models/user_model.dart';
import 'package:http/http.dart' as http;

class AddressPage extends StatefulWidget {
  final List<CartItem> cartItems;
  final int userId;

  const AddressPage({super.key, required this.cartItems, required this.userId});

  @override
  State<AddressPage> createState() => _AddressPageState();
}

class _AddressPageState extends State<AddressPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _villeController = TextEditingController();
  final _phoneController = TextEditingController();

  bool _useDropdown = true;
  bool _isLoading = false;

  List<UserModel> _users = [];
  List<PaysModel> _paysList = [];

  UserModel? _selectedUser;
  UserLogin? _loggedInUser;
  PaysModel? _selectedPays;

  @override
  void initState() {
    super.initState();
    fetchUsers();
    fetchPays();
  }

  Future<void> fetchUsers() async {
    try {
      final users = await ApiServiceAll.fetchAllUsers();
      setState(() {
        _users = users;
      });
    } catch (e) {
      throw Exception("erreur du chargement des pays");
    }
  }

  Future<void> fetchPays() async {
    try {
      final pays = await ApiServiceAll.fetchPays();
      setState(() {
        _paysList = pays;
      });
    } catch (e) {
      throw Exception("erreur du chargement des pays");
    }
  }

  Future<void> loginUser() async {
    setState(() => _isLoading = true);
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez remplir tous les champs.")),
      );
      setState(() => _isLoading = false);
      return;
    }

    try {
      final response = await http.post(
        Uri.parse("${ApiConfig.baseUrl}/login/"),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'email': email, 'password': password}),
      );

      setState(() => _isLoading = false);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(response.body);
        final userLogin = UserLogin.fromJson(data);

        setState(() {
          _loggedInUser = userLogin;
        });

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("✅ Connexion réussie !")));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("❌ Email ou mot de passe incorrect.")),
        );
      }
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("⚠️ Une erreur s'est produite.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Adresse de livraison")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child:
            _users.isEmpty || _paysList.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : Form(
                  key: _formKey,
                  child: ListView(
                    children: [
                      SwitchListTile(
                        title: const Text("Choisir un utilisateur existant"),
                        value: _useDropdown,
                        onChanged: (value) {
                          setState(() {
                            _useDropdown = value;
                            if (value) _loggedInUser = null;
                          });
                        },
                      ),
                      const SizedBox(height: 10),

                      _useDropdown
                          ? DropdownButtonFormField<UserModel>(
                            value: _selectedUser,
                            items:
                                _users.map((user) {
                                  return DropdownMenuItem<UserModel>(
                                    value: user,
                                    child: Text(user.email),
                                  );
                                }).toList(),
                            onChanged:
                                (value) =>
                                    setState(() => _selectedUser = value),
                            decoration: const InputDecoration(
                              labelText: "Utilisateur",
                              border: OutlineInputBorder(),
                            ),
                            validator:
                                (value) =>
                                    _useDropdown && value == null
                                        ? "Veuillez sélectionner un utilisateur."
                                        : null,
                          )
                          : Column(
                            children: [
                              TextFormField(
                                controller: _emailController,
                                decoration: const InputDecoration(
                                  labelText: "Email",
                                  border: OutlineInputBorder(),
                                ),
                                keyboardType: TextInputType.emailAddress,
                              ),
                              const SizedBox(height: 10),
                              TextFormField(
                                controller: _passwordController,
                                obscureText: true,
                                decoration: const InputDecoration(
                                  labelText: "Mot de passe",
                                  border: OutlineInputBorder(),
                                ),
                              ),
                              const SizedBox(height: 10),
                              ElevatedButton.icon(
                                onPressed: _isLoading ? null : loginUser,
                                icon:
                                    _isLoading
                                        ? const SizedBox(
                                          height: 16,
                                          width: 16,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        )
                                        : const Icon(Icons.login),
                                label: Text(
                                  _isLoading ? "Connexion..." : "Se connecter",
                                ),
                              ),
                            ],
                          ),

                      const SizedBox(height: 20),

                      DropdownButtonFormField<PaysModel>(
                        value: _selectedPays,
                        items:
                            _paysList.map((pays) {
                              return DropdownMenuItem<PaysModel>(
                                value: pays,
                                child: Text(pays.nomPays),
                              );
                            }).toList(),
                        onChanged:
                            (value) => setState(() => _selectedPays = value),
                        decoration: const InputDecoration(
                          labelText: "Pays",
                          border: OutlineInputBorder(),
                        ),
                        validator:
                            (value) =>
                                value == null
                                    ? "Veuillez choisir un pays."
                                    : null,
                      ),

                      const SizedBox(height: 20),

                      TextFormField(
                        controller: _villeController,
                        decoration: const InputDecoration(
                          labelText: "Ville",
                          border: OutlineInputBorder(),
                        ),
                        validator:
                            (value) =>
                                value == null || value.isEmpty
                                    ? "Ville requise."
                                    : null,
                      ),

                      const SizedBox(height: 20),

                      TextFormField(
                        controller: _phoneController,
                        decoration: const InputDecoration(
                          labelText: "Téléphone",
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.phone,
                        validator:
                            (value) =>
                                value == null || value.isEmpty
                                    ? "Téléphone requis."
                                    : null,
                      ),

                      const SizedBox(height: 20),

                      ElevatedButton.icon(
                        icon: const Icon(Icons.arrow_forward),
                        label: const Text("Continuer"),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            final userId =
                                _useDropdown
                                    ? _selectedUser?.id
                                    : _loggedInUser?.userId;

                            if (userId == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    "Veuillez d'abord vous connecter.",
                                  ),
                                ),
                              );
                              return;
                            }

                            final adresse = {
                              'user': userId,
                              'pays': _selectedPays!.id,
                              'numero_telephone': _phoneController.text,
                              'ville': _villeController.text,
                            };

                            Navigator.pushNamed(
                              context,
                              '/confirmation',
                              arguments: {
                                'cartItems': widget.cartItems,
                                'userId': userId,
                                'adresse': adresse,
                              },
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
      ),
    );
  }
}
