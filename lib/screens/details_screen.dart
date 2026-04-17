import 'package:flutter/material.dart';
import 'package:polymorph/data/products.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({required this.product, super.key});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _detailTile('Name', product.title),
          _detailTile('Price', '\$${product.price.toStringAsFixed(2)}'),
          _detailTile('Stock', '${product.stock}'),
          _detailTile('Description', product.description),
          _detailTile('Category', product.category),
          _detailTile('Brand', product.brand),
          _detailTile('Rating', '${product.rating}'),
          _detailTile('Weight', '${product.weight} g'),
        ],
      ),
    );
  }

  Widget _detailTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}