import 'package:flutter/material.dart';
import 'package:news/news/view/widgets/search_view.dart';
import 'package:news/shared/app_theme.dart';
import 'package:news/category/data/models/category_model.dart';
import 'package:news/category/view/widgets/category_details.dart';
import 'package:news/category/view/widgets/category_grid.dart';
import 'package:news/home/view/widgets/home_drawer.dart';
import 'package:news/settings/view/widgets/settings_tab.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.whiteColor,
        image: const DecorationImage(
          image: AssetImage(
            'assets/images/pattern.png',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        drawer: HomeDrawer(onDrawerItemSelected),
        appBar: AppBar(
          actions:  [
            InkWell(
              onTap: () {
                showSearch(context: context, delegate: SearchView());
              },
              child: Padding(
                padding:  EdgeInsets.all(MediaQuery.of(context).size.width*.01),
                child: Icon(Icons.search,
                  color: AppTheme.whiteColor,
                  size: 40,
                ),
              ),
            )
          ],
          title: Text(
            selectedCategory != null
                ? selectedCategory!.title
                : selectedDrawerItem == DrawerItem.settings
                    ? AppLocalizations.of(context)!.settings
                    : AppLocalizations.of(context)!.news,
          ),
        ),
        body: selectedCategory != null
            ? CategoryDetails(selectedCategory!.id)
            : selectedDrawerItem == DrawerItem.settings
                ? const SettingsTab()
                : CategoryGrid(onCategorySelected: onCategorySelected),
      ),
    );
  }

  var selectedDrawerItem = DrawerItem.categories;
  CategoryModel? selectedCategory;

  void onDrawerItemSelected(DrawerItem selectedItem) {
    selectedDrawerItem = selectedItem;
    selectedCategory = null;
    setState(() {});
    Navigator.of(context).pop();
  }

  void onCategorySelected(CategoryModel category) {
    selectedCategory = category;
    setState(() {});
  }
}
