import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utilities/routes/app_routes_names.dart';
import 'package:news_app/modules/main_layout/presentation/view/screens/main_layout_screen.dart';
import 'package:news_app/modules/main_layout/presentation/view_model/news_cubit.dart';
import 'package:news_app/modules/splash/screens/splash_screen.dart';

class AppRoute {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRouteNames.splashScreen:
        return MaterialPageRoute(builder: (_) => SplashScreen());

      case AppRouteNames.mainLayoutScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => NewsCubit(),
            child: MainLayoutScreen(),
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text("there's an error") ,
            ) ,
          ),
        );
    }
  }
}
