import 'package:dartz/dartz.dart';
import 'package:ecommerc_productlist/core/error/failures.dart';
import 'package:ecommerc_productlist/core/usecases/usecase.dart';
import 'package:ecommerc_productlist/data/models/product.dart';
import 'package:ecommerc_productlist/data/repositories/product_repository.dart';

class GetProducts implements UseCase<List<Product>, NoParams> {
  final ProductRepository repository;

  GetProducts(this.repository);

  @override
  Future<Either<Failure, List<Product>>> call(NoParams params) async {
    return await repository.getProducts();
  }
}
