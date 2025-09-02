import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/l10n.dart';
import '../../../data/models/product.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../detail/views/product_detail_page.dart';
import '../controllers/product_controller.dart';
import '../widgets/product_tile.dart';

class HomePage extends ConsumerStatefulWidget {
  final VoidCallback onToggleTheme;
  const HomePage({super.key, required this.onToggleTheme});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  String? _bannerMessage;

  @override
  void initState() {
    super.initState();
    Connectivity().onConnectivityChanged.listen((result) {
      if (mounted) setState(() => _bannerMessage = result.contains(ConnectivityResult.none) ? 'offline' : null);
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final productsAsync = ref.watch(productsProvider);
    final cartCount = ref.watch(cartProvider.select((s) => s.items.fold<int>(0, (p, e) => p + e.quantity)));

    return Scaffold(
      appBar: AppBar(
        title: Text(t.t('title')),
        actions: [
          IconButton(onPressed: widget.onToggleTheme, icon: const Icon(Icons.brightness_6)),
          Stack(
            children: [
              IconButton(
                onPressed: () => Navigator.pushNamed(context, '/cart'),
                icon: const Icon(Icons.shopping_cart_outlined),
              ),
              if (cartCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: CircleAvatar(radius: 9, child: Text('$cartCount', style: const TextStyle(fontSize: 11))),
                ),
            ],
          )
        ],
      ),
      body: Column(
        children: [
          if (_bannerMessage == 'offline')
            Container(
              width: double.infinity,
              color: Colors.amber.shade200,
              padding: const EdgeInsets.all(8),
              child: Text(t.t('no_internet',
              ), textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black
                ),
              ),
            ),
          Expanded(
            child: productsAsync.when(
              data: (products) => _Grid(products: products),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, st) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Failed to load products'),
                    const SizedBox(height: 8),
                    FilledButton(onPressed: () => setState(() {}), child: Text(t.t('retry'))),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Grid extends StatelessWidget {
  final List<Product> products;
  const _Grid({required this.products});
  @override
  Widget build(BuildContext context) {
    final cross = MediaQuery.of(context).size.width > 800
        ? 5
        : MediaQuery.of(context).size.width > 600
            ? 4
            : 2;
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cross,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.62,
      ),
      itemCount: products.length,
      itemBuilder: (_, i) => ProductTile(
        product: products[i],
        onTap: () => Navigator.pushNamed(
          context,
          ProductDetailPage.route,
          arguments: {
            'product': products[i],
          },
        ),
      ),
    );
  }
}
