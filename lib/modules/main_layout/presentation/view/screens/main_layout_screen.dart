import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_app/core/providers/theme_provider.dart';
import 'package:news_app/core/utilities/app_colors.dart';
import 'package:news_app/core/utilities/app_fonts.dart';
import 'package:news_app/core/utilities/app_images.dart';
import 'package:news_app/modules/main_layout/presentation/view/screens/article_screen.dart';
import 'package:news_app/modules/main_layout/presentation/view/screens/home_screen.dart';
import 'package:news_app/modules/main_layout/presentation/view/widgets/custom_drawer.dart';
import 'package:news_app/modules/main_layout/presentation/view_model/news_cubit.dart';
import 'package:news_app/modules/main_layout/presentation/view_model/news_states.dart';
import 'package:provider/provider.dart';

class MainLayoutScreen extends StatelessWidget {
  const MainLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    NewsCubit newsCubit = context.read<NewsCubit>();
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    bool isLight = themeProvider.themeMode == ThemeMode.light;
    return BlocBuilder<NewsCubit, NewsState>(
      buildWhen: ( prev , curr ) => prev.selectedCategory != curr.selectedCategory ,
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: isLight ? AppColors.white : AppColors.black,
            title: Text(
              state.selectedCategory == null
                  ? "home".tr()
                  : state.selectedCategory!.title.tr(),
              style: AppFonts.medium20.copyWith(
                color: isLight ? AppColors.black : AppColors.white,
              ),
            ),
            actions: [
              IconButton(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                onPressed: () {},
                icon: SvgPicture.asset(
                  AppImages.search,
                  width: 24.sp,
                  height: 24.sp,
                  colorFilter: ColorFilter.mode( isLight ? AppColors.black : AppColors.white, .srcIn, ),
                ),
              ),
            ],
          ),
          drawer: CustomDrawer(
            onTap: () {
              newsCubit.goHome();
              Navigator.pop(context); // to auto close the drawer
            },
          ),
          body: state.selectedCategory == null
              ? const HomeScreen( )
              : const ArticleScreen(),
        );
      },
    );
  }
}