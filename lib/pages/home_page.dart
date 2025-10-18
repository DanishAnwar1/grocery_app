import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/category_card.dart';
import 'package:grocery_app/widgets/my_app_bar.dart';
import 'package:grocery_app/widgets/my_drawer.dart';
import 'package:grocery_app/widgets/product_tile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // my appbar ...
      appBar: const MyAppBar(),
      // drawer!
      drawer: const MyDrawer(),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 32),
          // first title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Good morning, Mate",
              style: TextStyle(color: Colors.grey),
            ),
          ),
          // second text
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Let's order fresh\nitems for you",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade900,
                fontSize: 26,
              ),
            ),
          ),
          // categories
          const SizedBox(height: 20),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  "Categories",
                  style: TextStyle(
                    color: Colors.grey.shade900,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 250),
              Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
            ],
          ),
          // categories list!
          const SizedBox(height: 20),
          SizedBox(
            height: 150,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                CategoryCard(
                  color: Colors.green.shade100,
                  imagePath: "assets/vege_category.png",
                  title: "Vegetables",
                ),
                CategoryCard(
                  color: Colors.orange.shade100,
                  imagePath: "assets/fruits_category.png",
                  title: "Fruits",
                ),
                CategoryCard(
                  color: Colors.brown.shade100,
                  imagePath: "assets/meat_category.png",
                  title: "Meats",
                ),
                CategoryCard(
                  color: Colors.blue.shade100,
                  imagePath: "assets/drinks_category.png",
                  title: "Drinks",
                ),
              ],
            ),
          ),
          // orders
          const SizedBox(height: 20),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  "My Orders",
                  style: TextStyle(
                    color: Colors.grey.shade900,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 250),
              Icon(Icons.arrow_downward_outlined, color: Colors.grey, size: 16),
            ],
          ),
          // order list!
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              scrollDirection: Axis.vertical,
              children: [
                ProductTile(
                  productName: "Fresh Tomatoes",
                  productImagePath: "assets/Fresh_tomatos.png",
                  productPrice: 2.99,
                  productDate: "10 Oct 2025",
                ),
                ProductTile(
                  productName: "Juicy Oranges",
                  productImagePath: "assets/Juicy_Oranges.png",
                  productPrice: 3.49,
                  productDate: "08 Oct 2025",
                ),
                ProductTile(
                  productName: "Chicken Breast",
                  productImagePath: "assets/Chicken_breast.png",
                  productPrice: 5.99,
                  productDate: "06 Oct 2025",
                ),
                ProductTile(
                  productName: "Cold Drinks Pack",
                  productImagePath: "assets/Cold_Drinks_Pack.png",
                  productPrice: 4.25,
                  productDate: "05 Oct 2025",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
