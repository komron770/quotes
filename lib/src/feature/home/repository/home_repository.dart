import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class HomeRepository {
  static const String quoteUrl =
      'https://6b04308e9e7cafb37dc008f8.mockapi.io/quote';

  static Future<List<dynamic>> fetchQuotes() async {
    try {
      final response = await http.get(Uri.parse(quoteUrl));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return json.decode(response.body) as List<dynamic>;
      }
      throw HttpException('Something went wrong');
    } on SocketException {
      throw Exception('No internet connection');
    } on TimeoutException {
      throw Exception('Slow internet connection');
    }
  }

  static Future<void> createQuote({
    required String quote,
    required String author,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(quoteUrl),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: json.encode({'value': quote, 'author': author, 'likes': 0}),
      );

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw HttpException('Something went wrong');
      }
    } on SocketException {
      throw Exception('No internet connection');
    } on TimeoutException {
      throw Exception('Slow internet connection');
    }
  }

  static Future<void> updateLikes(String id, int likes) async {
    try {
      final response = await http.put(
        Uri.parse('$quoteUrl/$id'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: json.encode({'likes': likes}),
      );

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw HttpException('Something went wrong');
      }
    } on SocketException {
      throw Exception('No internet connection');
    } on TimeoutException {
      throw Exception('Slow internet connection');
    }
  }
}
