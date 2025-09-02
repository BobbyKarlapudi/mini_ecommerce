import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/cart_item.dart';
import '../../../data/models/product.dart';
import '../../../shared/storage/prefs_storage.dart';

class CartState {
  final List<CartItem> items;
  const CartState(this.items);

  double get total => items.fold(0.0, (p, e) => p + e.lineTotal);
}

class CartController extends StateNotifier<CartState> {
  CartController() : super(const CartState([])) {
    _load();
  }

  Future<void> _load() async {
    final raw = await PrefsStorage.loadCart();
    final list = raw.map((e) => CartItem.fromJson(e)).toList();
    state = CartState(list);
  }

  Future<void> _persist() async {
    await PrefsStorage.saveCart(state.items.map((e) => e.toJson()).toList());
  }

  void add(Product p) {
    final idx = state.items.indexWhere((e) => e.product.id == p.id);
    if (idx == -1) {
      state = CartState([...state.items, CartItem(product: p, quantity: 1)]);
    } else {
      final cur = state.items[idx];
      final updated = cur.copyWith(quantity: cur.quantity + 1);
      final items = [...state.items];
      items[idx] = updated;
      state = CartState(items);
    }
    _persist();
  }

  void removeOne(Product p) {
    final idx = state.items.indexWhere((e) => e.product.id == p.id);
    if (idx == -1) return;
    final cur = state.items[idx];
    if (cur.quantity <= 1) {
      final items = [...state.items]..removeAt(idx);
      state = CartState(items);
    } else {
      final items = [...state.items];
      items[idx] = cur.copyWith(quantity: cur.quantity - 1);
      state = CartState(items);
    }
    _persist();
  }

  void remove(Product p) {
    state = CartState([...state.items]..removeWhere((e) => e.product.id == p.id));
    _persist();
  }

  void clear() {
    state = const CartState([]);
    _persist();
  }
}

final cartProvider = StateNotifierProvider<CartController, CartState>((ref) => CartController());
