import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';
import '../models/post_model.dart';

/// Custom exception for API-related errors.
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';
  static const Duration _timeout = Duration(seconds: 15);

  // ───────────────────────── Users ─────────────────────────

  /// Fetches all 10 users from /users.
  Future<List<User>> fetchUsers() async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/users'))
          .timeout(_timeout);
      return _handleListResponse(response, User.fromJson);
    } on SocketException {
      throw ApiException('No internet connection. Please check your network.');
    } on HttpException {
      throw ApiException('HTTP error occurred while fetching users.');
    } on FormatException {
      throw ApiException('Invalid response format from server.');
    }
  }

  /// Fetches a single user by [id] from /users/{id}.
  Future<User> fetchUser(int id) async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/users/$id'))
          .timeout(_timeout);
      return _handleSingleResponse(response, User.fromJson);
    } on SocketException {
      throw ApiException('No internet connection. Please check your network.');
    } on HttpException {
      throw ApiException('HTTP error occurred while fetching user.');
    } on FormatException {
      throw ApiException('Invalid response format from server.');
    }
  }

  // ───────────────────────── Posts ─────────────────────────

  /// Fetches all posts from /posts.
  Future<List<Post>> fetchPosts() async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/posts'))
          .timeout(_timeout);
      return _handleListResponse(response, Post.fromJson);
    } on SocketException {
      throw ApiException('No internet connection. Please check your network.');
    } on HttpException {
      throw ApiException('HTTP error occurred while fetching posts.');
    } on FormatException {
      throw ApiException('Invalid response format from server.');
    }
  }

  /// Fetches posts for a specific user from /posts?userId={userId}.
  Future<List<Post>> fetchUserPosts(int userId) async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/posts?userId=$userId'))
          .timeout(_timeout);
      return _handleListResponse(response, Post.fromJson);
    } on SocketException {
      throw ApiException('No internet connection. Please check your network.');
    } on HttpException {
      throw ApiException('HTTP error occurred while fetching user posts.');
    } on FormatException {
      throw ApiException('Invalid response format from server.');
    }
  }

  // ─────────────────────── Helpers ─────────────────────────

  List<T> _handleListResponse<T>(
    http.Response response,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    _checkStatus(response);
    final List<dynamic> data = json.decode(response.body) as List<dynamic>;
    return data
        .map((item) => fromJson(item as Map<String, dynamic>))
        .toList();
  }

  T _handleSingleResponse<T>(
    http.Response response,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    _checkStatus(response);
    final Map<String, dynamic> data =
        json.decode(response.body) as Map<String, dynamic>;
    return fromJson(data);
  }

  void _checkStatus(http.Response response) {
    if (response.statusCode == 404) {
      throw ApiException('Resource not found (404).', statusCode: 404);
    } else if (response.statusCode >= 500) {
      throw ApiException(
        'Server error (${response.statusCode}). Please try again later.',
        statusCode: response.statusCode,
      );
    } else if (response.statusCode != 200) {
      throw ApiException(
        'Unexpected error (${response.statusCode}).',
        statusCode: response.statusCode,
      );
    }
  }
}
