import 'package:flutter/material.dart';
import '../models/product.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  final List<String> _sizes = ['S', 'M', 'L', 'XL'];
  String? _selectedSize;

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    final displaySizes =
        product.availableSizes.contains('One Size') ? ['One Size'] : _sizes;
    final isSoldOut = product.availableSizes.isEmpty;

    if (_selectedSize == null && !isSoldOut) {
      _selectedSize = product.availableSizes.first;
    }

    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Container(
                width: double.infinity,
                height: 190,
                color: Colors.grey.shade200,
                child: product.imageUrl.isNotEmpty
                    ? Image.network(
                        product.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.checkroom, size: 72),
                      )
                    : const Icon(Icons.checkroom, size: 72),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              product.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              '${product.category}  •  ${product.price.toStringAsFixed(0)} JD',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
            ),
            const SizedBox(height: 14),
            Text(
              product.description,
              style: const TextStyle(fontSize: 15, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text(
              'Select Size',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              children: displaySizes.map((size) {
                final isAvailable = product.availableSizes.contains(size);
                return ChoiceChip(
                  label: Text(isAvailable ? size : '$size (Out)'),
                  selected: _selectedSize == size,
                  onSelected: isAvailable
                      ? (_) {
                          setState(() {
                            _selectedSize = size;
                          });
                        }
                      : null,
                );
              }).toList(),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: isSoldOut
                  ? null
                  : () {
                      cartItems.add(
                        CartItem(product: product, size: _selectedSize!),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${product.name} ($_selectedSize) added to cart',
                          ),
                          action: SnackBarAction(
                            label: 'View Cart',
                            onPressed: () {
                              Navigator.pushNamed(context, '/cart');
                            },
                          ),
                        ),
                      );
                    },
              child: Text(isSoldOut ? 'Out of Stock' : 'Add to Cart'),
            ),
          ],
        ),
      ),
    );
  }
}