import 'package:ecommerc_productlist/core/theme/app_theme.dart';
import 'package:ecommerc_productlist/core/theme/theme_cubit.dart';
import 'package:ecommerc_productlist/presentation/screens/cart/cart_bloc.dart';
import 'package:ecommerc_productlist/presentation/screens/product/product_bloc.dart';
import 'package:ecommerc_productlist/presentation/screens/home/home_page.dart';
import 'package:ecommerc_productlist/presentation/screens/home/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<ThemeCubit>()),
        BlocProvider(create: (_) => di.sl<ProductBloc>()..add(FetchProductsEvent())),
        BlocProvider(create: (_) => di.sl<CartBloc>()..add(LoadCartEvent())),
        BlocProvider(create: (_) => di.sl<HomeCubit>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            title: 'E-Commerce App',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
            home: const HomePage(),
          );
        },
      ),
    );
  }
}
