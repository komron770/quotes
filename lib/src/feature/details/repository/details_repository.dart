import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;

class DetailRepository {
  static const String quoteUrl =
      'https://6b04308e9e7cafb37dc008f8.mockapi.io/quote';

  static Future<void> delete(String id) async {
    try {
      final response = await http.delete(Uri.parse('$quoteUrl/$id'));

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
