import 'package:flutter/material.dart';
import 'package:movie_browser_v2/features/favorites/view/view.dart';
import 'package:movie_browser_v2/features/list_movies/view/view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _sellectedPageIndex = 0;
  final _pageController = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (value) {
          setState(() {
            _sellectedPageIndex = value;
          });
        },
        children: const [
          ListMoviesScreen(),
          FavoritesScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: _sellectedPageIndex,
          onTap: _openPage,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.movie), label: "Фильмы"),
            BottomNavigationBarItem(
                icon: Icon(Icons.favorite), label: "Избранное"),
          ]),
    );
  }

  void _openPage(int index) {
    setState(() => _sellectedPageIndex = index);
    _pageController.animateToPage(index,
        duration: Duration(milliseconds: 500), curve: Curves.linear);
  }
}
