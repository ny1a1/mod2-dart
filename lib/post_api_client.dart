import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  ApiException(this.message, [this.statusCode]);

  @override
  String toString() => 'ApiException($statusCode): $message';
}

class PostApiClient {
  final baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<Map<String, dynamic>>> getPosts() async {
    try {
      final res = await http.get(
        Uri.parse('$baseUrl/posts'),
        headers: {'Accept': 'application/json'},
      );
      if (res.statusCode == 200) {
        return List<Map<String, dynamic>>.from(jsonDecode(res.body));
      }
      throw ApiException('Failed to load posts', res.statusCode);
    } catch (e) {
      throw ApiException(e.toString());
    }
  }

  Future<Map<String, dynamic>> getPostById(int id) async {
    try {
      final res = await http.get(
        Uri.parse('$baseUrl/posts/$id'),
        headers: {'Accept': 'application/json'},
      );
      if (res.statusCode == 200) {
        return jsonDecode(res.body);
      }
      throw ApiException('Post not found', res.statusCode);
    } catch (e) {
      throw ApiException(e.toString());
    }
  }

  Future<Map<String, dynamic>> createPost(String title, String body, int userId) async {
    try {
      final res = await http.post(
        Uri.parse('$baseUrl/posts'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({'title': title, 'body': body, 'userId': userId}),
      );
      if (res.statusCode == 201) {
        return jsonDecode(res.body);
      }
      throw ApiException('Failed to create post', res.statusCode);
    } catch (e) {
      throw ApiException(e.toString());
    }
  }

  Future<bool> deletePost(int id) async {
    try {
      final res = await http.delete(Uri.parse('$baseUrl/posts/$id'));
      if (res.statusCode == 200) return true;
      throw ApiException('Failed to delete post', res.statusCode);
    } catch (e) {
      throw ApiException(e.toString());
    }
  }
}
