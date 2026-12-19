import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mis_lab2/models/category.dart';

Future<List<Category>> loadCategories() async{
  final response=await http.get(Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php'));
  if(response.statusCode!=200){
    throw Exception("Failed to load categories (${response.statusCode})");
  }
  final Map<String,dynamic> data=jsonDecode(response.body);
  final  rawCategories=data['categories'] as List<dynamic>;
  final List<Category> categories=[];

  for(final c in rawCategories){
    categories.add(Category.fromJson(c as Map<String,dynamic>));
  }
  return categories;

}

List<Category> filterCategories(  List<Category> categories, {
      String query = '',
      String? selectedCategory,
    }) {
  final normalizedQuery = query.trim().toLowerCase();

  return categories.where((category) {
    final matchesCategory = selectedCategory == null ||
        selectedCategory == 'All' ||
        category.name == selectedCategory;

    final matchesQuery = normalizedQuery.isEmpty ||
        category.name.toLowerCase().contains(normalizedQuery) ||
        category.description.toLowerCase().contains(normalizedQuery);

    return matchesCategory && matchesQuery;
  }).toList();
}