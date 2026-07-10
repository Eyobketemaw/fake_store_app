import 'package:flutter/material.dart';

class ProductDetailScreen extends StatelessWidget {
  final dynamic product;   // The product data from API

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product['product_title']?.substring(0, 30) ?? 'Product Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Center(
              child: Image.network(
                product['product_photo'] ?? '',
                height: 300,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported, size: 100),
              ),
            ),
            const SizedBox(height: 20),

            // Title
            Text(
              product['product_title'] ?? 'No Title',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Price
            Text(
              '\$${product['product_price'] ?? 'N/A'}',
              style: const TextStyle(fontSize: 24, color: Colors.green, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            // Rating
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber),
                Text(' ${product['product_star_rating'] ?? 'N/A'} '),
                Text('(${product['product_num_ratings'] ?? 0} reviews)'),
              ],
            ),
            const SizedBox(height: 20),

            // Description
            const Text('Description:', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(product['product_description'] ?? 'No description available'),
            const SizedBox(height: 30),

            // Buy Button (placeholder)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Added to Cart (Demo)')),
                  );
                },
                child: const Text('Add to Cart'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}