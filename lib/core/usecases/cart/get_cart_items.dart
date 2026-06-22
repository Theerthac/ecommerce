import 'package:dartz/dartz.dart';
import 'package:ecommerc_productlist/core/error/failures.dart';
import 'package:ecommerc_productlist/core/usecases/usecase.dart';
import 'package:ecommerc_productlist/data/models/cart_item.dart';
import 'package:ecommerc_productlist/data/repositories/cart_repository.dart';

class GetCartItems implements UseCase<List<CartItem>, NoParams> {
  final CartRepository repository;

  GetCartItems(this.repository);

  @override
  Future<Either<Failure, List<CartItem>>> call(NoParams params) async {
    return await repository.getCartItems();
  }
}
