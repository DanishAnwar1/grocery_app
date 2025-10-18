import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/start_button.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // logo
            Image.asset(
              "assets/animated_logo.gif",
              width: 240,
              height: 240,
              fit: BoxFit.cover,
            ),
            // title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "We deliver fresh grocery at your home",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey.shade900,
                  fontWeight: FontWeight.bold,
                  fontSize: 38,
                ),
              ),
            ),
            // sub-title
            const SizedBox(height: 25),
            Text(
              "Order fresh items from us",
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            // start button
            const SizedBox(height: 50),
            const StartButton(),
          ],
        ),
      ),
    );
  }
}
