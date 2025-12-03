import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../config/providers/ConfigProvider.dart';
import '../../../core/models/category_model.dart';
import '../../../core/widgets/category_item.dart';
import '../provider/home_provider.dart';

class CategoriesTab extends StatelessWidget {
  const CategoriesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final home = context.watch<HomeProvider>();
    final theme = context.read<ConfigProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Good Morning\nHere is Some News For You",
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),

        Expanded(
          child: ListView.separated(
            itemCount: CategoryModel.categories.length,
            separatorBuilder: (_, __) => const SizedBox(height: 4),
            itemBuilder: (_, index) {
              final item = CategoryModel.categories[index];

              final imagePath = theme.isDark ? item.lightPhoto : item.darkPhoto;

              return CategoryItem(
                imagePath: imagePath,
                onTapAction: () => home.goToSources(index),
              );
            },
          ),
        ),
      ],
    );
  }
}
