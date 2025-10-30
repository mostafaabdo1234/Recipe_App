import 'package:flutter/material.dart';

class CustomListviewBuilder extends StatelessWidget {
  const CustomListviewBuilder({super.key, required this.ingredients});
  final List<Map<String,String>> ingredients;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: ingredients.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.black),
              children: [
                TextSpan(
                  text: (ingredients[index]['amount'] ?? '') + '  ',
                  style: const TextStyle(fontSize: 21),
                ),
                TextSpan(
                  text: ingredients[index]['ingredient'],
                  style: const TextStyle(fontSize: 21),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
