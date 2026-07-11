import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'https://real-time-amazon-data.p.rapidapi.com';

  static const String rapidApiKey =
      'a1ebd52abcmsh3a2d374691415aep17d584jsn4e49784a6d66';
  static const String rapidApiHost = 'real-time-amazon-data.p.rapidapi.com';

  static Map<String, String> get headers => {
    'X-RapidAPI-Key': rapidApiKey,
    'X-RapidAPI-Host': rapidApiHost,
    'Content-Type': 'application/json',
  };

  // Product Search
  Future<List<dynamic>> searchProducts({
    required String query,
    String country = 'US',
  }) async {
    try {
      final uri = Uri.parse('$baseUrl/search').replace(
        queryParameters: {'query': query, 'country': country, 'page': '1'},
      );

      final response = await http.get(uri, headers: headers);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        if (data['data'] != null && data['data']['products'] != null) {
          return data['data']['products'];
        }
      }
      return [];
    } catch (e) {
      print('Search Error: $e');
      return [];
    }
  }

  // Products by Category
  Future<List<dynamic>> getProductsByCategory({
    required String categoryId,
    String country = 'US',
    int page = 1,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl/products-by-category').replace(
        queryParameters: {
          'category_id': categoryId,
          'page': page.toString(),
          'country': country,
        },
      );

      final response = await http.get(uri, headers: headers);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        if (data['data'] != null && data['data']['products'] != null) {
          return data['data']['products'];
        }
      }
      return [];
    } catch (e) {
      print('Category Error: $e');
      return [];
    }
  }

  // GET Product Details by ASIN
  Future<dynamic> getProductDetails(String asin) async {
    try {
      final uri = Uri.parse(
        '$baseUrl/product-details',
      ).replace(queryParameters: {'asin': asin, 'country': 'US'});

      final response = await http.get(uri, headers: headers);

      print('Detail Status: ${response.statusCode}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to load product details');
      }
    } catch (e) {
      print('Product Details Error: $e');
      return null;
    }
  }
}
