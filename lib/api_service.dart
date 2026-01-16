import 'package:dio/dio.dart';
import 'api_models.dart';
import 'auth_repository.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://accessories-eshop.runasp.net',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  final AuthRepository _authRepository = AuthRepository();

  ApiService._internal() {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _authRepository.getToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (e, handler) {
        if (e.response?.statusCode == 401) {
          // Could trigger logout here if needed
        }
        return handler.next(e);
      },
    ));
  }

  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;

  Future<ProductResponse> getProducts() async {
    try {
      final response = await _dio.get('/api/products');
      if (response.statusCode == 200) {
        return ProductResponse.fromJson(response.data);
      } else {
        throw Exception('Failed to load products');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<CartResponse> getCart() async {
    try {
      final response = await _dio.get('/api/cart');
      if (response.statusCode == 200) {
        return CartResponse.fromJson(response.data);
      } else {
        throw Exception('Failed to load cart');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> addItem(String productId, int quantity) async {
    try {
      await _dio.post(
        '/api/cart/items',
        data: {
          'productId': productId,
          'quantity': quantity,
        },
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateItemQuantity(String itemId, int quantity) async {
    try {
      await _dio.put(
        '/api/cart/items/$itemId',
        data: {
          'id': itemId,
          'quantity': quantity,
        },
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> removeItem(String itemId) async {
    try {
      await _dio.delete('/api/cart/items/$itemId');
    } catch (e) {
      rethrow;
    }
  }
}
