
import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductTile extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductTile({
    super.key,
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      child: ListTile(
        onTap: onTap,
        leading: Image.asset(
          product.imagePath,
          width: 60,
          height: 60,
          fit: BoxFit.cover,
          semanticLabel: product.name,
        ),
        title: Text(
          product.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          '₱${product.price.toStringAsFixed(2)}',
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
