import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://fakestoreapi.com'));

  Future<List<dynamic>> fetchProducts() async {
    final res = await _dio.get('/products');
    return res.data as List<dynamic>;
  }
}
