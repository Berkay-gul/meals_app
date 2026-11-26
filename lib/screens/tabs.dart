import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/data/dummy_data.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/providers/favorites_provider.dart';
import 'package:meals_app/providers/meal_provider.dart';
import 'package:meals_app/screens/categories.dart';
import 'package:meals_app/screens/filters.dart';
import 'package:meals_app/screens/meals.dart';
import 'package:meals_app/widgets/main_drawer.dart';

const kInitialFilters = {
  Filter.glutenFree: false,
  Filter.lactoseFree: false,
  Filter.vegan: false,
  Filter.vegetarian: false,
};

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});

  @override
  ConsumerState<TabsScreen> createState() {
    return _TabsScreenState();
  }
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  Map<Filter, bool> _selectedFilters = kInitialFilters;

  // Meal class ozellikelrine sahip bos bir meal list objejesi olsuturduk

  int _selectedindex = 0;
  void _selectedPage(int index) {
    setState(() {
      _selectedindex = index;
    });
  }

  void _setScreen(String identifier) async {
    Navigator.of(context).pop();

    if (identifier == 'filters') {
      final result = await Navigator.of(context).push<Map<Filter, bool>>(
        MaterialPageRoute(
          builder: (ctx) => FiltersScreen(activeFilters: _selectedFilters),
        ),
      );
      // ?? operatoru kendinden onceki deger eger bos ise kendinden sonraki gelen degeri atiyor
      // yani result null mu diye bakiyor null ise kinitialfilters i resultsa atiyor degilse selectedfilters ataniyor .
      setState(() {
        _selectedFilters = result ?? kInitialFilters;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final meal = ref.watch(mealProvider);
    final avalibleMeals = meal.where((meal) {
      if (_selectedFilters[Filter.glutenFree]! && !meal.isGlutenFree) {
        return false;
      }
      if (_selectedFilters[Filter.lactoseFree]! && !meal.isLactoseFree) {
        return false;
      }
      if (_selectedFilters[Filter.vegan]! && !meal.isVegan) {
        return false;
      }
      if (_selectedFilters[Filter.vegetarian]! && !meal.isVegetarian) {
        return false;
      }
      return true;
    }).toList();
    Widget _activePage = CategoriesScreen(avalibleMeals: avalibleMeals);
    String _activePageTitle = 'Categories';

    if (_selectedindex == 1) {
      final favoriteMeal = ref.watch(favoriteMealsProvider);
      _activePage = MealsScreen(meals: favoriteMeal);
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
