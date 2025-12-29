import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/post_model.dart';

class ApiService {
  static Future<List<Post>> getPosts() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    );

    final data = jsonDecode(response.body) as List;
    return data.map((e) => Post.fromJson(e)).toList();
  }
}
