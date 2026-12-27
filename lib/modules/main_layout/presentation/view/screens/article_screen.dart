import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:news_app/core/providers/theme_provider.dart';
import 'package:news_app/core/utilities/app_colors.dart';
import 'package:news_app/core/utilities/app_fonts.dart';
import 'package:news_app/modules/main_layout/presentation/view/widgets/news_card.dart';
import 'package:news_app/modules/main_layout/presentation/view_model/news_cubit.dart';
import 'package:news_app/modules/main_layout/presentation/view_model/news_states.dart';
import 'package:provider/provider.dart';

class ArticleScreen extends StatelessWidget {
  const ArticleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    bool isLight = themeProvider.themeMode == ThemeMode.light;
    return BlocBuilder<NewsCubit, NewsState>(
      buildWhen: (prev, curr) => prev.sourcesState != curr.sourcesState || prev.sources != curr.sources,
      builder: (context, state) {
        return switch (state.sourcesState) {
          States.initial || States.loading => Center(
            child: CircularProgressIndicator(
              color: isLight ? AppColors.black : AppColors.white,
            ),
          ),
          States.fail => Center(
            child: Text(state.sourceErrorMsg ?? "something went wrong"),
          ),
          States.success =>
            state.sources.isEmpty
                ? Center(child: Text("No sources found"))
                : DefaultTabController(
                    length: state.sources.length,
                    child: Column(
                      children: [
                        TabBar(
                          dividerColor: AppColors.transparent,
                          tabAlignment: .start,
                          isScrollable: true,
                          indicatorColor: isLight
                              ? AppColors.black
                              : AppColors.white,
                          labelStyle: AppFonts.bold16.copyWith( color: isLight ? AppColors.black : AppColors.white, ),
                          unselectedLabelStyle: AppFonts.medium14.copyWith( color: isLight ? AppColors.black : AppColors.white, ),
                          tabs: state.sources.map((e) => Tab(text: e.name)).toList(),
                          onTap: (index) => context.read<NewsCubit>().updateSelectedSource(state.sources[index].id),
                        ),
                        SizedBox(height: 20.h),
                        Expanded(
                          child: BlocBuilder<NewsCubit, NewsState>(
                            buildWhen: (prev, curr) => prev.newsState != curr.newsState || prev.news != curr.news ,
                            builder: (context, state) {
                              return switch (state.newsState) {
                                States.initial || States.loading => Center(
                                  child: CircularProgressIndicator(
                                    color: isLight
                                        ? AppColors.black
                                        : AppColors.white,
                                  ),
                                ),
                                States.fail => Center(
                                  child: Text( state.newsErrorMsg ?? "something went wrong ", ),
                                ),
                                States.success => (state.news.isEmpty)
                                      ? Center(child: Text("No news found"))
                                      : ListView.separated(
                                          separatorBuilder: ( BuildContext context, int index, ) => SizedBox(height: 20.h),
                                          itemCount: state.news.length,
                                          itemBuilder: ( BuildContext context, int index, ) => NewsCard( article: state.news[index], ),
                                        ),
                              };
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
        };
      },
    );
  }
}
