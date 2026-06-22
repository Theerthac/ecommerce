import 'package:ecommerc_productlist/core/theme/theme_cubit.dart';
import 'package:ecommerc_productlist/data/datasource/local/cart_local_data_source.dart';
import 'package:ecommerc_productlist/data/repositories/cart_repository_impl.dart';
import 'package:ecommerc_productlist/data/repositories/cart_repository.dart';
import 'package:ecommerc_productlist/core/usecases/cart/add_to_cart.dart';
import 'package:ecommerc_productlist/core/usecases/cart/get_cart_items.dart';
import 'package:ecommerc_productlist/core/usecases/cart/update_quantity.dart';
import 'package:ecommerc_productlist/presentation/screens/cart/cart_bloc.dart';
import 'package:ecommerc_productlist/data/datasource/remote/product_remote_data_source.dart';
import 'package:ecommerc_productlist/data/repositories/product_repository_impl.dart';
import 'package:ecommerc_productlist/data/repositories/product_repository.dart';
import 'package:ecommerc_productlist/core/usecases/product/get_products.dart';
import 'package:ecommerc_productlist/presentation/screens/product/product_bloc.dart';
import 'package:ecommerc_productlist/presentation/screens/home/home_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // BLoC
  sl.registerFactory(() => ProductBloc(getProducts: sl()));
  sl.registerFactory(() => CartBloc(
        getCartItems: sl(),
        addToCart: sl(),
        updateQuantity: sl(),
      ));
  sl.registerFactory(() => ThemeCubit());
  sl.registerFactory(() => HomeCubit());

  // Use cases
  sl.registerLazySingleton(() => GetProducts(sl()));
  sl.registerLazySingleton(() => GetCartItems(sl()));
  sl.registerLazySingleton(() => AddToCart(sl()));
  sl.registerLazySingleton(() => UpdateQuantity(sl()));

  // Repository
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(client: sl()),
  );
  sl.registerLazySingleton<CartLocalDataSource>(
    () => CartLocalDataSourceImpl(sharedPreferences: sl()),
  );

  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => http.Client());
}
