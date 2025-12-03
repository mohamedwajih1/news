import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/models/articles_response/Article.dart';
import '../../../core/widgets/article_item.dart';
import '../provider/home_provider.dart';
import '../provider/sources_provider.dart';
import 'package:news/features/home_screen/provider/articles_provider.dart';
import 'package:news/core/models/sources_response/Sources.dart';

class ViewTab extends StatefulWidget {
  const ViewTab({super.key});

  @override
  State<ViewTab> createState() => _ViewTabState();
}

class _ViewTabState extends State<ViewTab> {
  late SourcesProvider src;
  late ArticlesProvider art;
  late HomeProvider home;

  @override
  void initState() {
    super.initState();
    src = SourcesProvider();
    art = ArticlesProvider();
  }

  @override
  void didChangeDependencies() async {
    super.didChangeDependencies();
    home = context.read<HomeProvider>();

    await src.loadSources(home.categoryIndex!);

    if (src.sources.isNotEmpty) {
      art.fetch(src.sources[src.selectedSource]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: src),
        ChangeNotifierProvider.value(value: art),
      ],
      child: Column(
        children: [
          if (home.searching)
            SafeArea(
              child: Padding(
                padding: EdgeInsets.only(left: 8.w, right: 8.w, top: 16.h),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: home.cancelSearch,
                      icon: const Icon(Icons.arrow_back),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: SizedBox(
                        height: 50.h,
                        child: TextFormField(
                          controller: home.searchCtrl,
                          cursorColor: Theme.of(context).secondaryHeaderColor,
                          style: TextStyle(
                            color: Theme.of(context).secondaryHeaderColor,
                          ),
                          decoration: InputDecoration(
                            hintText: "Search..",
                            suffix: IconButton(
                              onPressed: home.clearSearch,
                              icon: const Icon(Icons.clear),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                          ),
                          onFieldSubmitted: (value) {
                            art.fetch(
                              src.sources[src.selectedSource],
                              value,
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Consumer<SourcesProvider>(
            builder: (context, s, _) {
              if (s.isLoading) {
                return Center(
                  child: CircularProgressIndicator(
                    color: Theme.of(context).secondaryHeaderColor,
                  ),
                );
              }

              if (s.errorMessage != null) {
                return Text(
                  s.errorMessage!,
                  style: TextStyle(color: Colors.red, fontSize: 20.sp),
                );
              }

              if (s.sources.isEmpty) return const SizedBox();

              return DefaultTabController(
                initialIndex: s.selectedSource,
                length: s.sources.length,
                child: TabBar(
                  isScrollable: true,
                  dividerColor: Colors.transparent,
                  indicatorColor: Theme.of(context).secondaryHeaderColor,
                  labelColor: Theme.of(context).secondaryHeaderColor,
                  unselectedLabelColor: Theme.of(context).secondaryHeaderColor,
                  labelStyle: GoogleFonts.inter(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  unselectedLabelStyle: GoogleFonts.inter(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  onTap: (i) {
                    s.changeSource(i);
                    art.fetch(s.sources[i]);
                  },
                  tabs: s.sources.map((e) => Tab(text: e.name)).toList(),
                ),
              );
            },
          ),
          Consumer<ArticlesProvider>(
            builder: (context, a, _) {
              if (a.loading) {
                return CircularProgressIndicator(
                  color: Theme.of(context).secondaryHeaderColor,
                );
              }

              if (a.message != null) {
                return Text(
                  a.message!,
                  style: TextStyle(color: Colors.red, fontSize: 20.sp),
                );
              }

              return Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.only(top: 8),
                  itemCount: a.items.length,
                  itemBuilder: (_, i) => ArticleItem(article: a.items[i]),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
