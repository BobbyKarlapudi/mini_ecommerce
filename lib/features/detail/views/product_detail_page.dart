import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/product.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../../core/l10n.dart';

class ProductDetailPage extends ConsumerWidget {
  static const route = '/product';
  final Map<String, dynamic> product;
  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prod = product['product'] as Product;
    final t = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(prod.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Hero(
            tag: 'p-${prod.id}',
            child: AspectRatio(
              aspectRatio: 1,
              child: CachedNetworkImage(imageUrl: prod.imageUrl, fit: BoxFit.contain),
            ),
          ),
          const SizedBox(height: 16),
          Text(prod.title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text('₹ ${prod.price.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          Text(prod.description),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: FilledButton(
          onPressed: () {
            ref.read(cartProvider.notifier).add(prod);
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to cart')));
          },
          child: Text(t.t('add_to_cart')),
        ),
      ),
    );
  }
}
