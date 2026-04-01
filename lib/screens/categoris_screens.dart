import 'package:flutter/material.dart';
import 'package:siyaha/app_data.dart';
import '../widgets/category_item.dart';

class CategorisScrens extends StatelessWidget {
  const CategorisScrens({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      padding: EdgeInsets.all(10),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 200,
        childAspectRatio: 7 / 8,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      children: Categories_data.map(
        (categoryData) => CtegoreItem(
          categoryData.id,
          categoryData.title,
          categoryData.imageUrl,
        ),
      ).toList(),
    );
  }
}
