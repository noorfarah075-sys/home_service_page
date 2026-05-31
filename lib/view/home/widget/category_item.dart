import 'package:flutter/material.dart';
import 'package:home_service_app/core/res/colors_manager.dart';
import 'package:home_service_app/model/category_model.dart';


class CategoryItem extends StatelessWidget {
  final CategoryModel category;

  const CategoryItem({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: ColorsManager.cardColor,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: ColorsManager.accent, width: 1),
            ),
            child: Icon(category.icon, color: ColorsManager.blue, size: 26),
          ),
          const SizedBox(height: 6),
          Text(
            category.name,
            style: const TextStyle(color: ColorsManager.white, fontSize: 11),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}