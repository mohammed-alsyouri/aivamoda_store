import 'package:flutter/material.dart';
import '../models/product.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  static const double deliveryFee = 3.0;
  static const String validCoupon = 'AIVA10';

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _couponController = TextEditingController();

  bool _couponApplied = false;
  String? _couponMessage;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _couponController.dispose();
    super.dispose();
  }

  void _applyCoupon() {
    final code = _couponController.text.trim().toUpperCase();
    setState(() {
      if (code == validCoupon) {
        _couponApplied = true;
        _couponMessage = 'Coupon applied: 10% off!';
      } else {
        _couponApplied = false;
        _couponMessage = 'Invalid coupon code';
      }
    });
  }

  void _confirmOrder() {
    if (cartItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Your cart is empty')),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      final discount = _couponApplied ? cartTotal * 0.10 : 0.0;
      final finalTotal = cartTotal - discount + deliveryFee;
      setState(() {
        cartItems.clear();
        _couponApplied = false;
        _couponMessage = null;
        _couponController.clear();
      });
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Order Confirmed'),
          content: Text(
            'Thank you, ${_nameController.text}! Your order (${finalTotal.toStringAsFixed(2)} JD including delivery) has been received.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('Done'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final discount = _couponApplied ? cartTotal * 0.10 : 0.0;
    final finalTotal = cartTotal - discount + deliveryFee;

    return Scaffold(
      appBar: AppBar(title: const Text('Cart & Checkout')),
      body: cartItems.isEmpty
          ? const Center(
              child: Text(
                'Your cart is empty',
                style: TextStyle(fontSize: 16),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...List.generate(cartItems.length, (index) {
                    final item = cartItems[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        leading: const Icon(Icons.checkroom),
                        title: Text(item.product.name),
                        subtitle: Text(
                          'Size: ${item.size}  •  ${item.product.price.toStringAsFixed(0)} JD',
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () {
                            setState(() {
                              cartItems.removeAt(index);
                            });
                          },
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _couponController,
                          decoration: const InputDecoration(
                            labelText: 'Coupon Code',
                            hintText: 'AIVA10',
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: 100,
                        child: ElevatedButton(
                          onPressed: _applyCoupon,
                          child: const Text('Apply'),
                        ),
                      ),
                    ],
                  ),
                  if (_couponMessage != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        _couponMessage!,
                        style: TextStyle(
                          color: _couponApplied ? Colors.green : Colors.red,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Subtotal', style: TextStyle(fontSize: 15)),
                      Text(
                        '${cartTotal.toStringAsFixed(2)} JD',
                        style: const TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                  if (_couponApplied) ...[
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Discount (10%)',
                          style: TextStyle(fontSize: 15, color: Colors.green),
                        ),
                        Text(
                          '-${discount.toStringAsFixed(2)} JD',
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 6),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Delivery (All Jordan)',
                        style: TextStyle(fontSize: 15),
                      ),
                      Text(
                        '3.00 JD',
                        style: TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                  const Divider(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${finalTotal.toStringAsFixed(2)} JD',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Delivery Details',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _nameController,
                          decoration:
                              const InputDecoration(labelText: 'Full Name'),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Required'
                              : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          decoration:
                              const InputDecoration(labelText: 'Phone Number'),
                          validator: (v) => (v == null || v.trim().length < 9)
                              ? 'Enter a valid phone number'
                              : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _addressController,
                          decoration:
                              const InputDecoration(labelText: 'City / Address'),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Required'
                              : null,
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: _confirmOrder,
                          child: const Text('Confirm Order'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}