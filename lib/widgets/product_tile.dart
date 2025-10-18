import 'package:flutter/material.dart';
import 'package:grocery_app/model/cart.dart';

class ProductTile extends StatelessWidget {
  const ProductTile({
    super.key,
    required this.productName,
    required this.productImagePath,
    required this.productPrice,
    required this.productDate,
  });

  final String productName;
  final String productImagePath;
  final double productPrice;
  final String productDate;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 6,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          //  Product Image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              productImagePath,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 16),

          // Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Name
                Text(
                  productName,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade900,
                  ),
                ),

                const SizedBox(height: 6),

                // Product Price
                Text(
                  "Price: \$$productPrice",
                  style: TextStyle(
                    color: Colors.green.shade700,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 4),

                // Order Date
                Text(
                  " Ordered on: $productDate",
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                ),
              ],
            ),
          ),

          // Add to Cart Icon
          IconButton(
            onPressed: () {
              Cart.addToCart(
                productName,
                productImagePath,
                productPrice,
                productDate,
              );

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    "$productName added to cart!",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  duration: const Duration(seconds: 1),
                  backgroundColor: Colors.amberAccent,
                ),
              );
            },
            icon: const Icon(Icons.add_shopping_cart_rounded),
            color: Colors.green.shade600,
          ),
        ],
      ),
    );
  }
}
