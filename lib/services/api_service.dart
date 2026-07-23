import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/user.dart';

class ApiService {
  static const String baseUrl =
      'https://dayana-api.onrender.com/api/users';

  // LEER: obtener todos los usuarios
  Future<List<User>> getUsers() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((json) => User.fromJson(json as Map<String, dynamic>))
          .toList();
    }

    throw Exception(
      'No se pudieron obtener los usuarios. Código: ${response.statusCode}',
    );
  }

  // CREAR: registrar un nuevo usuario
  Future<void> createUser(User user) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toJson()),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception(
        'No se pudo crear el usuario. Código: ${response.statusCode}',
      );
    }
  }

  // ACTUALIZAR: modificar un usuario existente
  Future<void> updateUser(User user) async {
    if (user.id == null) {
      throw Exception('El usuario no tiene un ID válido.');
    }

    final response = await http.put(
      Uri.parse('$baseUrl/${user.id}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toJson()),
    );

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception(
        'No se pudo actualizar el usuario. Código: ${response.statusCode}',
      );
    }
  }

  // ELIMINAR: borrar un usuario por su ID
  Future<void> deleteUser(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/$id'),
    );

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception(
        'No se pudo eliminar el usuario. Código: ${response.statusCode}',
      );
    }
  }
}