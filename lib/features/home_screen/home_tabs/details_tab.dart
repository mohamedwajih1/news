import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/models/articles_response/Article.dart';
import '../../../core/resources/colors_manager.dart';
import '../provider/home_provider.dart';

class DetailsTab extends StatelessWidget {
  const DetailsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final home = context.watch<HomeProvider>();
    final Article? article = home.currentArticle;

    return Padding(
      padding: REdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitle(context, article?.title ?? ""),
          SizedBox(height: 16.h),
          _buildAuthorSection(article),
          SizedBox(height: 4.h),
          _buildDate(context, home, article?.publishedAt ?? ""),
          SizedBox(height: 16.h),
          _buildArticleImage(context, article?.urlToImage ?? ""),
          SizedBox(height: 16.h),
          const Divider(
            thickness: 1,
            color: ColorsManager.grey,
            indent: 16,
            endIndent: 16,
          ),
          SizedBox(height: 16.h),
          _buildDescription(context, article?.description ?? ""),
        ],
      ),
    );
  }

  Widget _buildTitle(BuildContext context, String text) {
    return Text(
      text,
      style: GoogleFonts.inter(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: Theme.of(context).secondaryHeaderColor,
      ),
    );
  }

  Widget _buildAuthorSection(Article? article) {
    return Row(
      children: [
        Text(
          "by ",
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: ColorsManager.grey,
          ),
        ),
        Text(
          article?.author ?? "",
          style: GoogleFonts.inter(
            fontSize: 14,
            decoration: TextDecoration.underline,
            decorationColor: Colors.blue,
            fontWeight: FontWeight.w500,
            color: Colors.blue,
          ),
        ),
      ],
    );
  }

  Widget _buildDate(BuildContext context, HomeProvider provider, String date) {
    return Text(
      provider.formatDateTime(date),
      style: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: ColorsManager.grey,
      ),
    );
  }

  Widget _buildArticleImage(BuildContext context, String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(
        url,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return Center(
            child: CircularProgressIndicator(
              color: Theme.of(context).secondaryHeaderColor,
            ),
          );
        },
        errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
      ),
    );
  }

  Widget _buildDescription(BuildContext context, String text) {
    return Text(
      text,
      style: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Theme.of(context).secondaryHeaderColor,
      ),
    );
  }
}
