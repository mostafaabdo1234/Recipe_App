import 'package:flutter/material.dart';
import 'package:recipe_app/pages/main_page.dart';
import 'package:recipe_app/widgets/custom_buttom.dart';

class InitialPage extends StatelessWidget {
  const InitialPage({super.key});
  static String id3='InitialPage';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/pizza-3010062_1280-removebg-preview.png',
              height: 350,
            ),
            Text(
              'Discover Tasty Recipes From Around The World',
              style: TextStyle(fontSize: 43, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 50),
            CustomButtom(
              text: 'Get Started',
              onTap: () {
                Navigator.pushNamed(context, MainPage.id);
              },
            ),
          ],
        ),
      ),
    );
  }
}
