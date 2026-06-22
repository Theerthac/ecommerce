import 'package:ecommerc_productlist/data/models/cart_item.dart';
import 'package:ecommerc_productlist/data/models/product_model.dart';
import 'package:ecommerc_productlist/data/models/product.dart';

class CartItemModel extends CartItem {
  const CartItemModel({
    required super.product,
    super.quantity = 1,
  });

  factory CartItemModel.fromEntity(CartItem entity) {
    return CartItemModel(
      product: entity.product,
      quantity: entity.quantity,
    );
  }

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      product: ProductModel.fromJson(json['product']),
      quantity: json['quantity'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': (product as ProductModel).toJson(),
      'quantity': quantity,
    };
  }
}
