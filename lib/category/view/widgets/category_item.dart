import 'package:flutter/material.dart';
import 'package:news/category/data/models/category_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CategoryItem extends StatelessWidget {
  final CategoryModel category;
  final int index;

  const CategoryItem({
    required this.category,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: category.color,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(16),
          topRight: const Radius.circular(16),
          bottomLeft: Radius.circular(index.isEven ? 16 : 0),
          bottomRight: Radius.circular(index.isOdd ? 16 : 0),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/${category.imageName}',
            height: MediaQuery.of(context).size.height * 0.1,
          ),
          Text(
            _getCategoryTitle(context, category.id),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
String _getCategoryTitle(BuildContext context, String key) {
  final local = AppLocalizations.of(context)!;

  switch (key) {
    case 'sports':
      return local.sports;
    case 'health':
      return local.health;
    case 'business':
      return local.business;
    case 'entertainment':
      return local.entertainment;
    case 'science':
      return local.science;
    case 'technology':
      return local.technology;
    default:
      return key;
  }
}