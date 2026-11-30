
import 'package:flutter/material.dart';
import '../../models/product.dart';
import '../../widgets/product_tile.dart';
import '../../widgets/product_card.dart';

class CatalogPage extends StatelessWidget {
  final List<Product> items;
  final Function(Product) onProductTap;
  final VoidCallback onThemeToggle;
  final bool isDarkMode;

  const CatalogPage({
    super.key,
    required this.items,
    required this.onProductTap,
    required this.onThemeToggle,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Product Catalog'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: onThemeToggle,
            icon: Icon(
              isDarkMode
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            tooltip: 'Toggle theme',
          ),
        ],
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          if (width < 600) {
            return ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final product = items[index];

                return ProductTile(
                  product: product,
                  onTap: () => onProductTap(product),
                );
              },
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: width < 840 ? 2 : 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.8,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final product = items[index];

              return ProductCard(
                product: product,
                onTap: () => onProductTap(product),
              );
            },
          );
        },
      ),
    );
  }
}
