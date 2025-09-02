import '../models/product.dart';
import '../services/api_service.dart';
import '../../shared/storage/prefs_storage.dart';

class ProductRepository {
  final ApiService api;
  ProductRepository(this.api);

  Future<List<Product>> getProducts({bool allowCache = true}) async {
    try {
      final data = await api.fetchProducts();
      final list = data.map((e) => Product.fromJson(e as Map<String, dynamic>)).toList();
      // cache fresh
      await PrefsStorage.cacheProducts(list.map((e) => e.toJson()).toList());
      return list;
    } catch (_) {
      if (!allowCache) rethrow;
      // fallback to cache offline
      final cached = await PrefsStorage.loadCachedProducts();
      return cached.map((e) => Product.fromJson(e)).toList();
    }
  }
}
