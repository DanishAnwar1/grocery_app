import 'package:flutter/material.dart';
import 'package:grocery_app/model/cart.dart';

class MyCartPage extends StatefulWidget {
  const MyCartPage({super.key});

  @override
  State<MyCartPage> createState() => _MyCartPageState();
}

class _MyCartPageState extends State<MyCartPage> {
  // method to remove item..
  void _removeItem(int index) {
    setState(() {
      Cart.removeFromCart(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          "My Cart",
          style: TextStyle(
            color: Colors.grey.shade900,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child:
                Cart.cartItems.isEmpty
                    ? const Center(
                      child: Text(
                        "Your Cart Is Empty 🛒",
                        style: TextStyle(fontSize: 20),
                      ),
                    )
                    : ListView.builder(
                      itemBuilder: (context, index) {
                        var item = Cart.cartItems[index];
                        return Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Container(
                            width: 300,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: ListTile(
                                leading: Image.asset(
                                  item["imagePath"],
                                  width: 60,
                                  height: 60,
                                ),
                                title: Text(item["name"]),
                                subtitle: Text("Price: \$${item["price"]}"),
                                trailing: IconButton(
                                  onPressed: () {
                                    _removeItem(index);
                                  },
                                  icon: Icon(
                                    Icons.delete_outlined,
                                    color: Colors.red,
                                    size: 26,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      itemCount: Cart.cartItems.length,
                    ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            decoration: BoxDecoration(
              color: Colors.amberAccent,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade400,
                  blurRadius: 6,
                  offset: const Offset(0, -2),
                ),
              ],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const Text(
                  "Total Amount",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "\$${Cart.getTotalPrice()}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    side: const BorderSide(color: Colors.white, width: 2),
                    backgroundColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 12,
                    ),
                  ),
                  onPressed: () {
                    Cart.cartItems.isEmpty
                        ? ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Cart Is Empty!"),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Colors.redAccent,
                            duration: Duration(seconds: 1),
                          ),
                        )
                        : ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Payment Successful! 💳"),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Colors.green,
                            duration: Duration(seconds: 1),
                          ),
                        );
                  },
                  child: const Text(
                    "Pay Now",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
