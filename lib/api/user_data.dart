import 'dart:convert';
import 'package:ecommerceapp/models/user.dart';
import 'package:http/http.dart' as http;

class UserData {
  final String baseUrl = "https://dummyjson.com";

  Future<List<User>> fetchUserData({int limit = 30, int skip = 0}) async {
    final url = Uri.parse("$baseUrl/users?limit=$limit&skip=$skip");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonBody = jsonDecode(response.body);
      final List usersJson = jsonBody['users'];
      return usersJson.map((u) => User.fromJson(u)).toList();
    } else {
      throw Exception("failed to load user: ${response.statusCode}");
    }
  }

  Future<User> fetchUserById(int id) async {
    final url = Uri.parse("$baseUrl/users/$id");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonBody = jsonDecode(response.body);
      return User.fromJson(jsonBody);
    } else {
      throw Exception("failed to load user:${response.statusCode}");
    }
  }
}
