import 'package:flutter/material.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/screens/categories.dart';
import 'package:meals_app/screens/meals.dart';
import 'package:meals_app/widgets/main_drawer.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() {
    return _TabsScreenState();
  }
}

class _TabsScreenState extends State<TabsScreen> {
  void _showInfoMessage(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  // Meal class ozellikelrine sahip bos bir meal list objejesi olsuturduk
  final List<Meal> _favoriteMeals = [];
  void _toggleMealFavoritesStatus(Meal meal) {
    // _favoitesMeals listesinde fonksyondan aldigimiz meal type da Meal! var mi diye kontrol
    //edip true yada false donduren tek satirlik kod.
    final isExsisting = _favoriteMeals.contains(meal);

    if (isExsisting) {
      setState(() {
        _favoriteMeals.remove(meal);
        _showInfoMessage('Meal is no longer in your favorites ');
      });
    } else {
      setState(() {
        _favoriteMeals.add(meal);
        _showInfoMessage('Marked as a favorite Meal');
      });
    }
  }

  int _selectedindex = 0;
  void _selectedPage(int index) {
    setState(() {
      _selectedindex = index;
    });
  }

  void _setScreen(String identifier) {
    if (identifier == 'filters') {
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget _activePage = CategoriesScreen(
      onToggleFavorites: _toggleMealFavoritesStatus,
    );
    String _activePageTitle = 'Categories';

    if (_selectedindex == 1) {
      _activePage = MealsScreen(
        meals: _favoriteMeals,
        onToggleFavorites: _toggleMealFavoritesStatus,
      );
      _activePageTitle = 'Favorites';
    }

    return Scaffold(
      appBar: AppBar(title: Text(_activePageTitle)),
      drawer: MainDrawer(onSelectScreen: _setScreen),
      body: _activePage,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectedPage,
        currentIndex: _selectedindex,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: 'Categories',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favorites'),
        ],
      ),
    );
  }
}
