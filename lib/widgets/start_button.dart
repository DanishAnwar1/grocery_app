import 'package:flutter/material.dart';
import 'package:grocery_app/pages/home_page.dart';

class StartButton extends StatelessWidget {
  const StartButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        // button functionality..
        Navigator.of(context).push(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) {
              return const HomePage();
            },
            transitionsBuilder: (
              context,
              animation,
              secondaryAnimation,
              child,
            ) {
              // scale plus fade transition!
              final customTransition = CurvedAnimation(
                parent: animation,
                curve: Curves.easeInOut,
              );
              return ScaleTransition(
                scale: Tween<double>(
                  begin: 0,
                  end: 1.0,
                ).animate(customTransition),
                child: FadeTransition(opacity: customTransition, child: child),
              );
            },
            transitionDuration: const Duration(seconds: 1),
            reverseTransitionDuration: const Duration(seconds: 1),
          ),
        );
      },
      // button style!
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.amberAccent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        minimumSize: const Size(250, 65),
        elevation: 7,
        shadowColor: Colors.amberAccent,
      ),
      // button text..
      child: Text(
        "Get Started",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
    );
  }
}
