import 'dart:convert';
import 'package:http/http.dart' as http;

class AddUserService {
  final String baseUrl = 'http://localhost:3008/user';

  Future<String?> createUser(String name, String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'name': name, 'email': email, 'password': password}),
      );

      if (response.statusCode == 201) {
        return "User created successfully!";
      } else {
        final errorMessage =
            jsonDecode(response.body)['message'] ?? "Failed to create user";
        throw Exception(errorMessage);
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }
}
