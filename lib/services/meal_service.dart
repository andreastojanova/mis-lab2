import 'dart:convert';

import 'package:mis_lab2/models/category.dart';
import 'package:mis_lab2/models/meal.dart';
import 'package:http/http.dart' as http;


Future<List<Meal>> loadMeals(Category category) async{
  final response=await http.get(Uri.parse('https://www.themealdb.com/api/json/v1/1/filter.php?c=${category.name}'));
  if(response.statusCode!=200){
    throw Exception("Failed to load meals (${response.statusCode})");
  }
  final Map<String,dynamic> data=jsonDecode(response.body);
  final List<dynamic>? rawMeals = data['meals'] as List<dynamic>?;
  final List<Meal> meals=[];
  if(rawMeals==null){
    return [];
  }

  for(final m in rawMeals){
    meals.add(Meal.fromJson(m as Map<String,dynamic>));
  }
  return meals;

}
List<Meal> searchMealsByQuery(List<Meal> meals, String query){
  final normalizedQuery=query.trim().toLowerCase();
  if(normalizedQuery.isEmpty){
    return meals;
  }
  return meals.where((meal)=> meal.name.toLowerCase().contains(query)).toList();
}
