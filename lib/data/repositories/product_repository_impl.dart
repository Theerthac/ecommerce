import 'package:dartz/dartz.dart';
import 'package:ecommerc_productlist/core/error/failures.dart';
import 'package:ecommerc_productlist/data/datasource/remote/product_remote_data_source.dart';
import 'package:ecommerc_productlist/data/models/product.dart';
import 'package:ecommerc_productlist/data/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Product>>> getProducts() async {
    try {
      final remoteProducts = await remoteDataSource.getProducts();
      return Right(remoteProducts);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return const Left(ServerFailure());
    }
  }
}
