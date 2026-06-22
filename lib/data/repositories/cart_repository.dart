import 'package:dartz/dartz.dart';
import 'package:ecommerc_productlist/core/error/failures.dart';
import 'package:ecommerc_productlist/data/models/cart_item.dart';
import 'package:ecommerc_productlist/data/models/product.dart';

abstract class CartRepository {
  Future<Either<Failure, List<CartItem>>> getCartItems();
  Future<Either<Failure, void>> addToCart(Product product);
  Future<Either<Failure, void>> updateQuantity(Product product, int quantity);
  Future<Either<Failure, void>> removeFromCart(Product product);
  Future<Either<Failure, void>> clearCart();
}
