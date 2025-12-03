import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../features/home_screen/provider/home_provider.dart';
import '../models/articles_response/Article.dart';

class ArticleItem extends StatelessWidget {
  final Article article;

  const ArticleItem({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final home = context.read<HomeProvider>();

    return InkWell(
      onTap: () => home.openModal(context, article),
      child: Padding(
        padding: REdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Container(
          height: 361.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor,
            border: Border.all(
              color: Theme.of(context).secondaryHeaderColor,
              width: 1.w,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: REdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: CachedNetworkImage(
                      imageUrl: article.urlToImage ?? "",
                      fit: BoxFit.cover,
                      progressIndicatorBuilder: (context, url, progress) =>
                          CircularProgressIndicator(
                            value: progress.downloaded.toDouble(),
                            color: Theme.of(context).secondaryHeaderColor,
                          ),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  article.title ?? "",
                  style: Theme.of(context).textTheme.headlineMedium,
                  maxLines: 3,
                ),
                SizedBox(height: 16.h),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        article.author ?? "",
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                    const Spacer(),
                    Expanded(
                      child: Text(
                        home.formatDateTime(article.publishedAt ?? ""),
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
