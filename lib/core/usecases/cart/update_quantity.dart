import 'package:dartz/dartz.dart';
import 'package:ecommerc_productlist/core/error/failures.dart';
import 'package:ecommerc_productlist/core/usecases/usecase.dart';
import 'package:ecommerc_productlist/data/repositories/cart_repository.dart';
import 'package:ecommerc_productlist/data/models/product.dart';
import 'package:equatable/equatable.dart';

class UpdateQuantity implements UseCase<void, UpdateQuantityParams> {
  final CartRepository repository;

  UpdateQuantity(this.repository);

  @override
  Future<Either<Failure, void>> call(UpdateQuantityParams params) async {
    return await repository.updateQuantity(params.product, params.quantity);
  }
}

class UpdateQuantityParams extends Equatable {
  final Product product;
  final int quantity;

  const UpdateQuantityParams({required this.product, required this.quantity});

  @override
  List<Object?> get props => [product, quantity];
}
