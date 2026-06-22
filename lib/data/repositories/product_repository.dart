import 'package:dartz/dartz.dart';
import 'package:ecommerc_productlist/core/error/failures.dart';
import 'package:ecommerc_productlist/data/models/product.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<Product>>> getProducts();
}
