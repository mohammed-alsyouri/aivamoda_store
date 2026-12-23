class Product {
  final String name;
  final String category;
  final double price;
  final String description;
  final String imageUrl;
  final List<String> availableSizes;

  const Product({
    required this.name,
    required this.category,
    required this.price,
    required this.description,
    this.imageUrl = '',
    this.availableSizes = const ['S', 'M', 'L', 'XL'],
  });
}

class CartItem {
  final Product product;
  final String size;

  CartItem({required this.product, required this.size});
}

List<Product> sampleProducts = [
  const Product(
    name: 'Classic Black Hoodie',
    category: 'Hoodies',
    price: 25.0,
    description: 'Comfortable everyday hoodie with a clean minimalist fit.',
    imageUrl:
        'https://images.squarespace-cdn.com/content/v1/64b981271b7ff462b8df7d6c/1740505615713-T0JQ7RXITB8K85WM5081/squarespace-upload-temp-2025-02-25-0eb021ad-dd43-4cda-8cfd-02c24a6c4d401836915403150242495.png?format=1500w',
    availableSizes: ['S', 'M', 'L'],
  ),
  const Product(
    name: 'Slim Fit Jeans',
    category: 'Pants',
    price: 30.0,
    description: 'Dark blue denim jeans suitable for daily campus wear.',
    imageUrl:
        'https://images.squarespace-cdn.com/content/v1/588fe3091b631bae057e82ea/29fa3a2b-5ca5-411b-be7a-7a3d916f2cc7/straight-leg-jeans-blue-denim-mens.jpg?format=1000w',
    availableSizes: ['M', 'L', 'XL'],
  ),
  const Product(
    name: 'Leather Crossbody Bag',
    category: 'Bags',
    price: 22.0,
    description: 'Compact bag for phone, wallet, and daily essentials.',
    imageUrl:
        'https://images.squarespace-cdn.com/content/v1/63ff423f4ea735134f6108f1/59251979-c245-4da6-a611-e12d9b0bc5d3/Molly-brown-leather-pocket-crossbody-bag-model+%2811%29.jpg?format=1500w',
    availableSizes: ['One Size'],
  ),
  const Product(
    name: 'White Basic T-Shirt',
    category: 'T-Shirts',
    price: 12.0,
    description: 'Soft cotton t-shirt with a relaxed fit.',
    imageUrl:
        'https://images.squarespace-cdn.com/content/v1/5d11fd45b9e7020001a6a368/1682079441204-M3KUVSQX0TK4Y2HO3X1W/knitted_t_shirt_0.jpg?format=1500w',
    availableSizes: ['S', 'M', 'L', 'XL'],
  ),
];

List<CartItem> cartItems = [];

double get cartTotal =>
    cartItems.fold(0, (sum, item) => sum + item.product.price);