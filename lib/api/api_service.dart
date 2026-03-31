import 'dart:convert';
import 'package:http/http.dart' as http;

String apiURL = 'https://dummyjson.com/products';

Future<List<dynamic>> getProducts() async {
  final response = await http.get(Uri.parse(apiURL));

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return data['products'];
  } else {
    throw Exception('Failed to load products.');
  }
}

Future<Map<String, dynamic>> getSingleProduct(int productId) async {
  final response = await http.get(Uri.parse('$apiURL/$productId'));

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return data;
  } else {
    throw Exception('Failed to load product details.');
  }
}