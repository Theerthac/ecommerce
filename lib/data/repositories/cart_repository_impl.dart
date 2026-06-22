import 'package:dartz/dartz.dart';
import 'package:ecommerc_productlist/core/error/failures.dart';
import 'package:ecommerc_productlist/data/datasource/local/cart_local_data_source.dart';
import 'package:ecommerc_productlist/data/models/cart_item_model.dart';
import 'package:ecommerc_productlist/data/models/cart_item.dart';
import 'package:ecommerc_productlist/data/repositories/cart_repository.dart';
import 'package:ecommerc_productlist/data/models/product.dart';
import 'package:ecommerc_productlist/data/models/product_model.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource localDataSource;

  CartRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, void>> addToCart(Product product) async {
    try {
      final currentItems = await localDataSource.getCartItems();
      
      final index = currentItems.indexWhere((item) => item.product.id == product.id);
      if (index >= 0) {
        currentItems[index] = CartItemModel(
          product: product, 
          quantity: currentItems[index].quantity + 1
        );
      } else {
        currentItems.add(CartItemModel(product: product, quantity: 1));
      }
      
      await localDataSource.saveCartItems(currentItems);
      return const Right(null);
    } catch (e) {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> clearCart() async {
    try {
      await localDataSource.saveCartItems([]);
      return const Right(null);
    } catch (e) {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<CartItem>>> getCartItems() async {
    try {
      final items = await localDataSource.getCartItems();
      return Right(items);
    } catch (e) {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> removeFromCart(Product product) async {
    try {
      final currentItems = await localDataSource.getCartItems();
      currentItems.removeWhere((item) => item.product.id == product.id);
      await localDataSource.saveCartItems(currentItems);
      return const Right(null);
    } catch (e) {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> updateQuantity(Product product, int quantity) async {
    try {
      final currentItems = await localDataSource.getCartItems();
      final index = currentItems.indexWhere((item) => item.product.id == product.id);
      
      if (index >= 0) {
        if (quantity > 0) {
           currentItems[index] = CartItemModel(
             product: product, 
             quantity: quantity
           );
        } else {
           currentItems.removeAt(index);
        }
        await localDataSource.saveCartItems(currentItems);
      }
      return const Right(null);
    } catch (e) {
      return const Left(CacheFailure());
    }
  }
}
