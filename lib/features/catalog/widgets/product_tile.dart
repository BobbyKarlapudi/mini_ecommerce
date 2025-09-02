import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../data/models/product.dart';
import '../../cart/controllers/cart_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/l10n.dart';
import 'price_text.dart';

class ProductTile extends ConsumerWidget {
  final Product product;
  final VoidCallback onTap;
  const ProductTile({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    return InkWell(
      onTap: onTap,
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Hero(
                tag: 'p-${product.id}',
                child: CachedNetworkImage(imageUrl: product.imageUrl, fit: BoxFit.contain),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 6),
                  PriceText(price: product.price),
                  const SizedBox(height: 8),
                  FilledButton.tonal(
                    onPressed: () {
                      ref.read(cartProvider.notifier).add(product);
                      // light animation via snackbar
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Added to cart'), duration: Duration(milliseconds: 600)),
                      );
                    },
                    child: Text(t.t('add_to_cart')),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
