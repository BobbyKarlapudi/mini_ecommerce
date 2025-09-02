import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsStorage {
  static const _cartKey = 'cart_v1';
  static const _cacheKey = 'products_cache_v1';

  static Future<void> saveCart(List<Map<String, dynamic>> items) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_cartKey, jsonEncode(items));
  }

  static Future<List<Map<String, dynamic>>> loadCart() async {
    final sp = await SharedPreferences.getInstance();
    final raw = sp.getString(_cartKey);
    if (raw == null) return [];
    final decoded = jsonDecode(raw) as List;
    return decoded.cast<Map<String, dynamic>>();
  }

  static Future<void> cacheProducts(List<Map<String, dynamic>> productsJson) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_cacheKey, jsonEncode(productsJson));
  }

  static Future<List<Map<String, dynamic>>> loadCachedProducts() async {
    final sp = await SharedPreferences.getInstance();
    final raw = sp.getString(_cacheKey);
    if (raw == null) return [];
    final decoded = jsonDecode(raw) as List;
    return decoded.cast<Map<String, dynamic>>();
  }
}
