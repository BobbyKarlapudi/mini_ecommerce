import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/l10n.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../../data/models/product.dart';

class CartPage extends ConsumerWidget {
  static const route = '/cart';
  const CartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final state = ref.watch(cartProvider);
    final controller = ref.read(cartProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(t.t('cart'))),
      body: state.items.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemBuilder: (_, i) {
                final item = state.items[i];
                final p = item.product;
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                  title: Text(p.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                  subtitle: Text('₹ ${p.price.toStringAsFixed(2)}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(onPressed: () => controller.removeOne(p), icon: const Icon(Icons.remove_circle_outline)),
                      Text('${item.quantity}')
                          ,
                      IconButton(onPressed: () => controller.add(p), icon: const Icon(Icons.add_circle_outline)),
                      const SizedBox(width: 8),
                      IconButton(onPressed: () => controller.remove(p), icon: const Icon(Icons.delete_outline)),
                    ],
                  ),
                );
              },
              separatorBuilder: (_, __) => const Divider(),
              itemCount: state.items.length,
            ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Text('${t.t('total')}: ₹ ${state.total.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleMedium),
            ),
            FilledButton(onPressed: () {}, child: const Text('Checkout')),
          ],
        ),
      ),
    );
  }
}
