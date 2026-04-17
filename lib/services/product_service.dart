import 'package:dio/dio.dart';
import 'package:polymorph/data/products.dart';

class ProductService {
  ProductService({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: 'https://dummyjson.com',
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 10),
              ),
            );

  final Dio _dio;

  Future<List<Product>> fetchProducts() async {
    final response = await _dio.get<dynamic>('/products');
    final data = response.data;

    if (data is! Map<String, dynamic>) {
      throw Exception('Unexpected API response shape.');
    }

    final productsJson = data['products'];
    if (productsJson is! List) {
      throw Exception('Products list not found in response.');
    }

    return productsJson
        .whereType<Map<String, dynamic>>()
        .map(Product.fromJson)
        .toList();
  }
}
