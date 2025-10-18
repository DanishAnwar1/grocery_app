class Cart {
  // static list that holds all the items added to the cart.
  static List<Map<String, dynamic>> cartItems = [];

  // Method to add a new item into the cart.
  static void addToCart(
    String name,
    String imagePath,
    double price,
    String date,
  ) {
    cartItems.add({
      'name': name,
      'imagePath': imagePath,
      'price': price,
      'date': date,
    });
  }

  // Method to remove an item from the cart.
  static void removeFromCart(int index) {
    cartItems.removeAt(index);
  }

  // Method to calculate the total price of all items currently in the cart.
  static double getTotalPrice() {
    double total = 0;

    for (var item in cartItems) {
      total += item['price'];
    }

    return total;
  }
}
