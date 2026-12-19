import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mis_lab2/models/category.dart';
import 'package:mis_lab2/models/meal.dart';
import 'package:mis_lab2/services/meal_service.dart';
import 'package:mis_lab2/widgets/meal_grid.dart';

class CategoryMealsScreen extends StatefulWidget {
  final Category category;
  const CategoryMealsScreen({super.key, required this.category, meal});

  @override
  State<StatefulWidget> createState() => _CategoryMealsScreenState();
}

class _CategoryMealsScreenState extends State<CategoryMealsScreen> {
  final TextEditingController _searchController=TextEditingController();
  List<Meal> _meals = [];
  String? _errorMessage;
  bool _isLoading = true;
  String _searchQuery='';


  @override
  void initState() {
    super.initState();
    _loadMealList();
  }
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadMealList() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final meals = await loadMeals(widget.category);
      if (!mounted) return;
      setState(() {
        _meals = meals;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final visibleMeals = searchMealsByQuery(_meals, _searchQuery);
    Widget body;

    if(_isLoading){
      body=const Center(child:CircularProgressIndicator());
    }else if(_errorMessage!=null){
      body=Center(child: Text(_errorMessage!));
    }else if(_meals.isEmpty){
      body=Center(child: Text("No meals found."));
    }else {
      body = Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search meals...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isEmpty
                    ? null
                    : IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() => _searchQuery = value);
              },
            ),
          ),
          Expanded(
            child: visibleMeals.isEmpty
                ? const Center(child: Text('No meals found.'))
                : MealGrid(meals: visibleMeals),
          ),
        ],
      );
    }




    return Scaffold(
      appBar: AppBar(title: Text(widget.category.name)),
      body: body,
    );

  }
}
