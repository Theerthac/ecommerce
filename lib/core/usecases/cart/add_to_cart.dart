import 'package:dartz/dartz.dart';
import 'package:ecommerc_productlist/core/error/failures.dart';
import 'package:ecommerc_productlist/core/usecases/usecase.dart';
import 'package:ecommerc_productlist/data/repositories/cart_repository.dart';
import 'package:ecommerc_productlist/data/models/product.dart';

class AddToCart implements UseCase<void, Product> {
  final CartRepository repository;

  AddToCart(this.repository);

  @override
  Future<Either<Failure, void>> call(Product params) async {
    return await repository.addToCart(params);
  }
}
