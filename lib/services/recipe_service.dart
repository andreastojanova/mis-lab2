import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mis_lab2/models/recipe.dart';

Future<Recipe> loadRecipeById(String id) async {
  final uri = Uri.https(
    'www.themealdb.com',
    '/api/json/v1/1/lookup.php',
    {'i': id},
  );

  final response = await http.get(uri);
  if (response.statusCode != 200) {
    throw Exception('Failed to load recipe (${response.statusCode})');
  }

  final Map<String, dynamic> data = jsonDecode(response.body);
  final List<dynamic>? meals = data['meals'] as List<dynamic>?;
  if (meals == null || meals.isEmpty) {
    throw Exception('Recipe not found');
  }

  return Recipe.fromJson(meals.first as Map<String, dynamic>);
}

Future<Recipe> loadRandomRecipe() async {
  final uri = Uri.https('www.themealdb.com', '/api/json/v1/1/random.php');

  final response = await http.get(uri);
  if (response.statusCode != 200) {
    throw Exception('Failed to load random recipe (${response.statusCode})');
  }

  final Map<String, dynamic> data = jsonDecode(response.body);
  final List<dynamic>? meals = data['meals'] as List<dynamic>?;
  if (meals == null || meals.isEmpty) {
    throw Exception('Random recipe not found');
  }

  return Recipe.fromJson(meals.first as Map<String, dynamic>);
}
