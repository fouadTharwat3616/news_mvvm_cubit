import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CategoryModel {
  final String id;
  final String title;
  final String imageName;
  final Color color;

  CategoryModel({
    required this.id,
    required this.title,
    required this.imageName,
    required this.color,
  });

  static List<CategoryModel> categories = [
    CategoryModel(
      id: 'sports',
      title:'Sports',
      imageName: 'ball.png',
      color: const Color(0xffC91C22),
    ),
    CategoryModel(
      id: 'health',
      title:'Health',
      imageName: 'health.png',
      color: const Color(0xffED1E79),
    ),
    CategoryModel(
      id: 'business',
      title:'Business',
      imageName: 'bussines.png',
      color: const Color(0xffCF7E48),
    ),
    CategoryModel(
      id: 'entertainment',
      title:'Entertainment',
      imageName: 'environment.png',
      color: const Color(0xff4882CF),
    ),
    CategoryModel(
      id: 'science',
      title:'Science',
      imageName: 'science.png',
      color: const Color(0xffF2D352),
    ),
    CategoryModel(
      id: 'technology',
      title:'Technology',
      imageName: 'Politics.png',
      color: const Color(0xff003E90),
    )
  ];
}
