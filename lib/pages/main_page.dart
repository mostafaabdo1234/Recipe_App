import 'package:flutter/material.dart';
import 'package:recipe_app/pages/categories_page.dart';
import 'package:recipe_app/pages/favorite_page.dart';
import 'package:recipe_app/pages/home_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});
  static String id='MainPage';

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectIndex=0;
  final List<Widget> page=[
    HomePage(),
    CategoriesPage(),
    FavoritePage()
  ];
  void onTap(int index){
    setState(() {
      selectIndex=index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: page[selectIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: selectIndex,
        onTap: onTap,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home,size: 30,), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.category,size: 30), label: 'Categories'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite,size: 30),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}