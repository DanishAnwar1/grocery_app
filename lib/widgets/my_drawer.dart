import 'package:flutter/material.dart';
import 'package:grocery_app/pages/intro_page.dart';
import 'package:grocery_app/pages/my_cart_page.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //  Logo Section
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40.0),
            child: Image.asset(
              "assets/animated_logo.gif",
              width: 160,
              height: 160,
            ),
          ),

          //  Home Tile
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: ListTile(
              leading: Icon(
                Icons.home_outlined,
                color: Colors.grey.shade800,
                size: 26,
              ),
              title: Text(
                "Home",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey.shade900,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                Navigator.of(context).pop();
              },
            ),
          ),

          //  My Cart Tile
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: ListTile(
              leading: Icon(
                Icons.shopping_cart_outlined,
                color: Colors.grey.shade800,
                size: 26,
              ),
              title: Text(
                "My Cart",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey.shade900,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                _navigateWithTransition(context, const MyCartPage());
              },
            ),
          ),

          const Spacer(),

          //  Exit Tile
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: ListTile(
              leading: Icon(
                Icons.logout_outlined,
                size: 32,
                color: Colors.amber,
              ),
              title: Text(
                "Exit",
                style: TextStyle(
                  color: Colors.grey.shade900,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              onTap: () {
                _navigateWithTransition(context, const IntroPage());
              },
            ),
          ),
        ],
      ),
    );
  }

  // helper method for the navigation with same transition!
  void _navigateWithTransition(BuildContext context, Widget page) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) {
          return page;
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final customTransition = CurvedAnimation(
            parent: animation,
            curve: Curves.easeInOut,
          );
          return ScaleTransition(
            scale: Tween<double>(
              begin: 0.3,
              end: 1.0,
            ).animate(customTransition),
            child: FadeTransition(opacity: customTransition, child: child),
          );
        },
        transitionDuration: const Duration(seconds: 1),
        reverseTransitionDuration: const Duration(seconds: 1),
      ),
    );
  }
}
